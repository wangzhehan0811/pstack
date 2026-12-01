#!/usr/bin/env bash
# 将格式良好的行附加到“展示您的工作”决策日志 (TSV)。
# 用法： log.sh <logfile> <phase> <decision> <why> <evidence> <result>
set -euo pipefail

if [ "$#" -ne 6 ]; then
	printf 'usage: log.sh <logfile> <phase> <decision> <why> <evidence> <result>\n' >&2
	exit 1
fi

logfile="$1"
shift

logdir="$(dirname "$logfile")"
if [ -n "$logdir" ] && [ "$logdir" != "." ] && [ ! -d "$logdir" ]; then
	mkdir -p "$logdir"
fi

# 此处使用 `>>`，切勿使用 `>`。网络安装可能会导致日志测试失败
# 存在的。那么成本就是一个杂散的标题行，而不是行。
if [ ! -s "$logfile" ]; then
	printf 'ts\tphase\tdecision\twhy\tevidence\tresult\n' >> "$logfile"
fi

ts="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
# 去掉制表符/换行符/CR，使单元格保留在一行上，并为任何单元格添加前缀
# 电子表格会将其第一个字符解析为公式（=、+、-、@）
# 用单引号。该技能期望读入此日志
# 电子表格，因此攻击者控制的证据（PR 标题、文件名、
# 当审阅者时，生成的文本）不得成为公式执行
# 打开文件。
clean() {
	local v
	v=$(printf '%s' "$1" | tr '\t\n\r' '   ')
	case "$v" in
		=*|+*|-*|@*) printf "'%s" "$v" ;;
		*) printf '%s' "$v" ;;
	esac
}
printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
	"$ts" "$(clean "$1")" "$(clean "$2")" "$(clean "$3")" "$(clean "$4")" "$(clean "$5")" \
	>> "$logfile"
