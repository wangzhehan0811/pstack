---
name: no-comments
description: "生成评论 Sicko，修复已接受的发现，并为声明的约束提供编码。"
disable-model-invocation: true
---

<a id="no-comments"></a>
# 清理多余注释

生成评论 Sicko。根据已接受的调查结果采取行动。

敬请评论Sicko的新鲜视角。

<a id="scope"></a>
## 适用范围

使用调用者的文件或差异。否则，使用针对基础分支的当前差异，默认为 `main`，包括工作树。

<a id="steps"></a>
## 步骤

1. 使用 `subagent_type: "comment-sicko"` 生成 `Task`。通过范围。根据 **poteto-mode** 技能的子代理部分，选择每个子代理的作业推理级别。不要重述其规则。如果您的运行环境没有将 comment-sicko 注册为子代理（除带有 pstack 插件的 Cursor 之外的任何运行环境），请生成一个通用子代理：`Agent` in Claude Code (`subagent_type: general-purpose`)、`task` in OpenCode (`subagent_type: general`)、`spawn_agent` 中的 Codex。其提示符逐字为[`references/comment-sicko.md`](references/comment-sicko.md)，然后是范围。如果您的运行环境没有子代理工具（如 Pi 中没有扩展），请在范围内重新运行该提示。
2. 检查其报告并进行比较。拒绝应用程序代码编辑、范围转义、异常保护删除、错误陈述的 `MUST KILL` 原因以及将保留的故意代码视为有罪的标记。重塑我们代码惊喜上的标志仍然可操作。不要恢复这些评论。城堡只有在证明它是我们无法改变的东西的情况下才能生存。审计错过了范围内的 lint 和 TypeScript 抑制。正确性或安全性抑制仍然可操作 `MUST KILL`。仅在具有确切例外和范围证明的情况下恢复删除。在接受薄 `IMPORTANT` 或 `do not remove` 杀死或保留之前，跟踪其符号或在其上运行 `/why`。如果杀戮不明确，则不要恢复。如果保留被驳斥或仍然不明确，请将其删除，但关于外部规则的 `REVIEW` 保留除外，该保留将一直保留到有人检查该规则为止。 Report it open.恢复并重新运行一份被拒绝的报告，并指定故障。如果您也拒绝重新运行，则仅恢复被拒绝的结果，将其报告为开放状态，然后继续处理已接受的结果。
3. 通过删除死路径、删除参数或使用真实的 API 直接修复琐碎的接受标志。如果任何修复需要形状，请为接受的集和周围代码运行 `/architect` 一次。停在草图上。建筑师的形状。步骤4实施。
4. 在范围内实施最小的根本原因修复。删除所有指定的解决方法。如果根本原因超出了范围，则进行范围内最小的修复并报告其余的未解决问题。 **principle-fix-root-causes** 和 **principle-redesign-from-first-principles** 技能仅用于指导目的。既不授权扩大围栏，也不授权修复围栏外的实例。切勿用螺栓固定症状防护装置。
5. 约束注释显示 `do not remove`、`do not change wording` 或 `talk to X before changing`。离开保留了我们无法改变的事情。提供最便宜的范围内类型、运行时、测试或 CI lint。等待交互批准。无人值守和评估需要呼叫者预先批准。如果获得批准，请编码然后删除。否则，删除、报告约束打开并草绘超出范围的工作。
6. 报告删除计数、恢复评论、`REVIEW` 保留、重新运行、架构草图、修复、编码提供、编码、非强制约束和其他开放工作。
