<a id="opening-a-pr"></a>
### 开设 PR

在所有其他操作手册的末尾引用。

从主干之外的 git 工作树开始工作，并排除不相关的工作。重新调整为小的、可登陆的提交。在提交之前通过 diff 运行 `cursor-team-kit` 中的 `/deslop`。

标题：`type(scope): subject`，命名一个携带零钱时的真实符号。正文：一分钟的简报，共 40 行，其中 `##` 标题按顺序排列，删除空标题：`## Why`、`## What changed`、`## Scope`、`## Tradeoffs`（仅拒绝审稿人会询问的替代方案）、`## Blast Radius`、 `## Verification`。

按基础分支堆栈后续内容。打开PRs准备好，通过运行PR工具和`draft: false`。如果没有，请在没有 `--draft` 的情况下使用 `gh pr create`，或者在 Origin 的 CLI 解析存储库时使用 `origin pr create --status open`。打开 PR 不会启动PR 跟进。
