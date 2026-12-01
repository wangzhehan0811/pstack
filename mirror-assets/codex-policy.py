#!/usr/bin/env python3
"""将 pstack 技能已有的“仅允许显式调用”标记提供给 Codex。

Codex 忽略 SKILL.md frontmatter 中的 `disable-model-invocation: true`，
而是读取 `agents/openai.yaml`。本脚本为每个带此标记的技能写入
`skills/<name>/agents/openai.yaml`，设置 `allow_implicit_invocation: false`，
使 Codex 不将该技能加入启动提示，但仍可按名称调用。
若技能移除了标记或已被删除，本脚本会删除此前为其生成的文件。
不是由本脚本生成的文件则保留。

每次同步后从存储库根运行： python3 mirror-assets/codex-policy.py
使用 --check 时，如果文件丢失或过时，它不会更改任何内容并退出 1。
"""

import pathlib
import sys

MARK = "# Written by mirror-assets/codex-policy.py from disable-model-invocation in SKILL.md. Do not edit.\n"
BODY = MARK + "policy:\n  allow_implicit_invocation: false\n"


def explicit_only(skill_md: pathlib.Path) -> bool:
    """读取技能前置信息，判断它是否只允许显式调用。"""
    lines = skill_md.read_text().splitlines()
    if not lines or lines[0].strip() != "---":
        return False
    for line in lines[1:]:
        if line.strip() == "---":
            return False
        if line.strip() == "disable-model-invocation: true":
            return True
    return False


def main() -> int:
    """生成或检查调用策略，并只清理由本脚本管理的过期文件。"""
    check = "--check" in sys.argv[1:]
    skills = pathlib.Path("skills")
    if not skills.is_dir():
        sys.exit("Run this from the repo root.")
    want = {
        md.parent / "agents" / "openai.yaml"
        for md in skills.glob("*/SKILL.md")
        if explicit_only(md)
    }
    stale = []
    for path in sorted(want):
        if path.exists() and not path.read_text().startswith(MARK):
            print(f"left alone, not written by this script: {path}")
            continue
        if not path.exists() or path.read_text() != BODY:
            stale.append(path)
            if not check:
                path.parent.mkdir(exist_ok=True)
                path.write_text(BODY)
    for path in sorted(skills.glob("*/agents/openai.yaml")):
        if path in want or not path.read_text().startswith(MARK):
            continue
        stale.append(path)
        if not check:
            path.unlink()
            if not any(path.parent.iterdir()):
                path.parent.rmdir()
            if not any(path.parent.parent.iterdir()):
                path.parent.parent.rmdir()
    for path in stale:
        print(f"{'stale' if check else 'updated'}: {path}")
    print(f"{len(want)} explicit-only skills, {len(stale)} {'stale' if check else 'changed'}.")
    return 1 if check and stale else 0


if __name__ == "__main__":
    sys.exit(main())
