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

# 此处使用 `>>`，绝不用 `>`。网络挂载可能让已有日志未通过下面的检测。
# 这样最多多出一行表头，不会丢失已有记录。
if [ ! -s "$logfile" ]; then
	printf 'ts\tphase\tdecision\twhy\tevidence\tresult\n' >> "$logfile"
fi

ts="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
# 去除制表符、换行符和回车符，使每个单元格保持在一行。
# 若单元格首字符会被电子表格解析为公式（=、+、-、@），则加单引号前缀。
# 本技能预期会用电子表格读取日志，因此攻击者可控制的证据（PR 标题、
# 文件名、生成文本）不能在评审者打开文件时触发公式执行。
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
