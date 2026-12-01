<a id="opening-a-pr"></a>
### 创建 PR

在其他操作手册末尾调用。

在从主干分出的 git 工作树中工作，排除无关改动。通过变基整理为可合并的小提交。提交前，对差异运行 `cursor-team-kit` 的 `/deslop`。

标题使用 `type(scope): subject`；若变更围绕具体代码符号展开，应在标题中点明。正文是一份一分钟内可读完、不足 40 行的简报，`##` 标题按以下顺序排列，省略空项：`## Why`、`## What changed`、`## Scope`、`## Tradeoffs`（仅列出被否决、且评审者本会追问的备选方案）、`## Blast Radius`、`## Verification`。

按基分支堆叠后续 PR。通过本轮使用的 PR 工具，以 `draft: false` 创建可供评审的 PR。没有该工具时，使用不带 `--draft` 的 `gh pr create`；若 Origin CLI 能解析仓库，则使用 `origin pr create --status open`。创建 PR 不会自动开始 PR 跟进。
