---
name: no-comments
description: "启动 Comment Sicko，修复经认可的发现，并提出将注释中的约束转成可执行规则的方案。"
disable-model-invocation: true
---

<a id="no-comments"></a>
# 清理多余注释

启动 Comment Sicko，处理经认可的发现。

尊重 Comment Sicko 作为新审阅者的独立视角。

<a id="scope"></a>
## 适用范围

使用调用方指定的文件或 diff。未指定时，检查当前代码相对基准分支的差异，包括工作区改动，基准分支默认为 `main`。

<a id="steps"></a>
## 步骤

1. 用 `subagent_type: "comment-sicko"` 启动 `Task`，传入范围。根据 **poteto-mode** 技能的子代理部分，选择适合任务的推理级别。不要复述其规则。如果运行环境未注册 comment-sicko 子代理（除安装了 pstack 插件的 Cursor 外都是如此），则使用通用子代理：Claude Code 的 `Agent`（`subagent_type: general-purpose`）、OpenCode 的 `task`（`subagent_type: general`）、Codex 的 `spawn_agent`。提示必须是 [`references/comment-sicko.md`](references/comment-sicko.md) 的完整原文，后接范围。若运行环境没有子代理工具，如未安装扩展的 Pi，就自行以全新视角按该提示重新审阅指定范围。
2. 检查报告及 diff。拒绝应用代码修改、越界修改、删除受例外规则保护的注释、理由不实的 `MUST KILL`，以及将保留的有意设计代码误判为问题的标记。对自身代码中意外行为提出的结构调整标记仍须处理，不要恢复这些注释。只有证明注释涉及我们无法改变的事物，才可保留。检查是否遗漏范围内的 lint 或 TypeScript 抑制注释；屏蔽正确性或安全性检查的抑制仍是应处理的 `MUST KILL`。只有提供准确的例外依据及范围内证据，才恢复被删除的注释。接受证据不足的 `IMPORTANT` 或 `do not remove` 注释删除或保留决定前，追踪相关符号或运行 `/why`。删除理由仍不明确时，不要恢复。保留理由被反驳或仍不明确时，应删除；但涉及外部规则、标为 `REVIEW` 的保留注释除外，须等规则核查后再处理，并报告为待解决。报告被拒绝时，回退并指出失败原因，重跑一次。重跑仍被拒绝时，仅回退其中不被接受的发现，将它们列为待解决，继续处理已接受的发现。
3. 简单的已接受问题可直接通过删除死路径、移除参数或使用真实 API 修复。若任何修复需要结构设计，就对已接受的问题及周围代码统一运行一次 `/architect`，到草图为止。architect 负责设计，第 4 步负责实现。
4. 在范围内实施最小的根因修复，删除所有点名的变通方案。根因超出范围时，交付范围内最小修复，并报告其余待解决工作。**principle-fix-root-causes** 和 **principle-redesign-from-first-principles** 只指导修复意图，不授权扩大范围，也不授权修复范围外的实例。不得叠加仅掩盖症状的防护。
5. 约束注释包括 `do not remove`、`do not change wording` 或 `talk to X before changing`。涉及我们无法改变之事的保留注释应留下。提出成本最低、范围内可行的类型约束、运行时检查、测试或 CI lint 方案。交互运行时等待批准，无人值守及评测运行须由调用方预先批准。获批则先编码约束，再删除注释；否则删除注释，报告约束尚未强制执行，并概述范围外所需工作。
6. 报告删除数量、恢复的注释、`REVIEW` 保留项、重跑情况、架构草图、修复、约束编码提案及已完成编码、未强制执行的约束和其他待解决工作。
