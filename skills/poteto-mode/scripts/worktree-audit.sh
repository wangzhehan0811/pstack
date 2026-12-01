#!/usr/bin/env bash
# 只读工作树清理审计。根据大小、合并状态、未提交工作、远程/PR 状态，
# 以及最近使用该工作树的聊天，对每个 git 工作树分类。
# 输出按大小排序的表格及建议分类，不执行任何删除；
# 删除仍须按操作手册由人类把关。
#
# 用法：worktree-audit.sh [-b|--base <ref>] [repo-path]
#   repo-path 默认为当前仓库。
#   -b 设置 MERGED 列用于比对的引用（如 origin/integration）。
#   未指定时，依次尝试 origin/HEAD、origin/main、origin/master。
#   origin/HEAD 是远程默认分支，不一定是 PR 的目标分支；
#   两者不同时，传入 -b。
set -u

base=""
while [ $# -gt 0 ]; do
	case "$1" in
	-b|--base) [ $# -ge 2 ] || { echo "error: $1 needs a ref" >&2; exit 2; }; base="$2"; shift 2 ;;
	-h|--help) sed -n '2,/^set -u/p' "$0" | sed '$d; s/^# \{0,1\}//'; exit 0 ;;
	-*) echo "error: unknown option: $1" >&2; exit 2 ;;
	*) break ;;
	esac
done

repo="${1:-$(git rev-parse --show-toplevel 2>/dev/null)}"
[ -z "$repo" ] && { echo "not in a git repo; pass a repo path" >&2; exit 1; }
cd "$repo" || exit 1
git rev-parse --git-dir >/dev/null 2>&1 || { echo "error: not a git repo: $repo" >&2; exit 1; }

# 主工作树为第一个条目，其余均为待审计候选。
main_wt=$(git worktree list --porcelain | awk '/^worktree /{print $2; exit}')

if [ -z "$base" ]; then
	for cand in "$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null)" origin/main origin/master; do
		[ -n "$cand" ] && git rev-parse --verify --quiet "$cand^{commit}" >/dev/null && { base="$cand"; break; }
	done
	[ -z "$base" ] && { echo "error: no base ref (origin/HEAD, origin/main, origin/master all missing); pass -b <ref>" >&2; exit 1; }
	echo "warn: no -b given; MERGED checks against $base" >&2
fi

# 合并检查以基线引用为准。尽力获取最新引用，失败可继续（初次审计允许使用旧引用）。
# 获取必须在检查前进行，因为 -b 可能指定尚未获取的分支。
# 即使是单分支克隆，显式 refspec 也能创建该引用。
case "$base" in
origin/*) git fetch origin "+refs/heads/${base#origin/}:refs/remotes/$base" --quiet 2>/dev/null \
	|| echo "warn: could not fetch $base; merged column may be stale" >&2 ;;
esac
git rev-parse --verify --quiet "$base^{commit}" >/dev/null 2>&1 || { echo "error: base ref not found: $base" >&2; exit 1; }

# GNU coreutils（Linux、Homebrew gnubin）将 `stat -f` 解释为文件系统状态，
# 将 `date -r` 参数解释为文件，因此在此统一选定 stat 和 date 的参数。
if stat -c %Y / >/dev/null 2>&1; then
	stat_fmt=(-c '%Y %n'); fmt_day() { date -d "@$1" '+%Y-%m-%d'; }
else
	stat_fmt=(-f '%m %N'); fmt_day() { date -r "$1" '+%Y-%m-%d'; }
fi

# 一次性按分支获取 PR 状态，格式为 [{number, state, head}]，state 使用小写。
# 若 Origin CLI 能读取本仓库 PR 则使用 Origin，否则使用 gh；
# 两者均不可用时，结果为空。
prs=$(mktemp)
if command -v origin >/dev/null 2>&1 \
	&& raw=$(origin pr list --author "@me" --state all --limit 1000 \
		--json number,status,headRef 2>/dev/null); then
	printf '%s' "$raw" | jq '[.[] | {number, state: .status, head: .headRef}]' > "$prs" 2>/dev/null
elif raw=$(gh pr list --author "@me" --state all --limit 1000 \
	--json number,state,headRefName 2>/dev/null); then
	printf '%s' "$raw" | jq '[.[] | {number, state: (.state | ascii_downcase), head: .headRefName}]' > "$prs" 2>/dev/null
fi
[ -s "$prs" ] || echo "[]" > "$prs"

# 根据工作区路径获取各运行环境的会话记录目录：Cursor、Claude Code、Pi。
# Codex 和 OpenCode 不按项目对会话进行分组，因此不会搜索它们。
slash_slug() { printf '%s' "$1" | sed 's#^/##; s#/#-#g'; }
claude_slug() { printf '%s' "$1" | sed 's#[^A-Za-z0-9]#-#g'; }
transcript_dirs() {
	for d in "$HOME/.cursor/projects/$(slash_slug "$1")/agent-transcripts" \
		"$HOME/.claude/projects/$(claude_slug "$1")" \
		"$HOME/.pi/agent/sessions/--$(slash_slug "$1")--"; do
		[ -d "$d" ] && printf '%s\n' "$d"
	done
}
now=$(date +%s)

echo "# base: $base"
printf "SIZE\tAGE\tMERGED\tDIRTY\tREMOTE\tPR\tLAST_CHAT\tBUCKET\tWORKTREE\n"

git worktree list --porcelain | awk '/^worktree /{print $2}' | while read -r wt; do
	[ "$wt" = "$main_wt" ] && continue

	size=$(du -sh "$wt" 2>/dev/null | awk '{print $1}')
	head=$(git -C "$wt" rev-parse HEAD 2>/dev/null)
	head_ts=$(git -C "$wt" log -1 --format='%ct' HEAD 2>/dev/null || echo 0)
	age=$([ "$head_ts" -gt 0 ] 2>/dev/null && echo "$(( (now - head_ts) / 86400 ))d" || echo "?")

	# 压缩合并后的源分支并非基线分支的祖先，因此应以 PR 状态为依据；
	# merge-base 只能识别快进或变基合并。
	git merge-base --is-ancestor "$head" "$base" 2>/dev/null && merged=YES || merged=no

	# 区分真正的未完成工作（已跟踪文件的修改）和可丢弃的未跟踪临时文件。
	porcelain=$(git -C "$wt" status --porcelain 2>/dev/null)
	if [ -z "$porcelain" ]; then dirty=clean
	elif printf '%s\n' "$porcelain" | grep -qv '^??'; then
		dirty="wip:$(printf '%s\n' "$porcelain" | grep -cv '^??')"
	else dirty="scratch:$(printf '%s\n' "$porcelain" | grep -c '^??')"; fi

	branch=$(git -C "$wt" symbolic-ref --quiet --short HEAD 2>/dev/null || echo "")
	if [ -z "$branch" ]; then remote=detached
	elif git -C "$wt" show-ref --verify --quiet "refs/remotes/origin/$branch"; then
		[ "$(git -C "$wt" rev-parse "origin/$branch" 2>/dev/null)" = "$head" ] \
			&& remote=pushed \
			|| remote="ahead$(git -C "$wt" rev-list --count "origin/$branch..HEAD" 2>/dev/null)"
	else remote=no-remote; fi

	pr=$([ -n "$branch" ] && jq -r --arg b "$branch" \
		'.[] | select(.head==$b) | "#\(.number)/\(.state)"' "$prs" 2>/dev/null | head -1)
	[ -z "$pr" ] && pr="-"

	# 查找会话记录显示曾在此工作树操作的最近聊天。匹配路径后紧接“/”或引号，
	# 避免用 glint-482 匹配到 glint-482-r37。
	# 同时搜索主仓库和当前工作树各自的会话记录目录。
	last="-"; last_ts=0
	dirs=$( { transcript_dirs "$main_wt"; transcript_dirs "$wt"; } | sort -u)
	if [ -n "$dirs" ]; then
		f=$(printf '%s\n' "$dirs" | tr '\n' '\0' | xargs -0 rg -l -e "${wt}/" -e "${wt}\"" 2>/dev/null \
			| xargs stat "${stat_fmt[@]}" 2>/dev/null | sort -rn | head -1)
		if [ -n "$f" ]; then last_ts=$(echo "$f" | awk '{print $1}')
			last=$(fmt_day "$last_ts" 2>/dev/null); fi
	fi
	recent=$([ "$last_ts" -gt 0 ] 2>/dev/null && [ $(( (now - last_ts) / 86400 )) -le 4 ] && echo yes || echo no)

	case "$dirty" in wip:*) bucket=hold-wip ;; *)
		case "$pr" in */open|*/draft) bucket=hold-open-pr ;; *)
			if [ "$recent" = yes ]; then bucket=verify-recent-chat
			elif [ "$merged" = YES ] || [ "$pr" != "-" ]; then bucket=safe
			else bucket=review; fi ;;
		esac ;;
	esac

	printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" \
		"$size" "$age" "$merged" "$dirty" "$remote" "$pr" "$last" "$bucket" "$wt"
done | sort -t$'\t' -k1,1 -rh

rm -f "$prs"
