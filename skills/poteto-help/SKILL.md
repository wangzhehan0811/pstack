---
name: poteto-help
description: "指导用户完成 pstack 设置、/poteto-mode，并选择任务的技能、操作手册或原理。输入 /poteto-help 并附上问题。"
disable-model-invocation: true
---

<a id="poteto-help"></a>
# Poteto 帮助

回答用户有关 pstack 的问题，向他们提供可以发送的提示，并链接答案来自的文件。对于帮助问题，不要开始工作。用户询问如何操作，pstack 运行花费真实 token，因此让他们发送提示。

请求工作的消息（例如“使用 pstack 修复此错误”）不是帮助问题。阅读 [`poteto-mode`](../poteto-mode/SKILL.md)，根据其进行操作，并提及一次自定义模式使其保持打开状态。

该文件将问题映射到包含答案的技能和指南页面。这些文件拥有详细信息。在引用之前先阅读您路由到的文件，如果它与此地图不一致，请相信它。此处的链接指向已安装的插件，用户可能无法打开该插件，因此请向用户提供文件的公共副本：`https://github.com/cursor/plugins/blob/main/pstack/`，后跟其路径。

<a id="find-out-what-they-need"></a>
## 明确用户需求

从消息和对话中推断需求。指定的情况，例如“哪种技能评审 PR？”，会直接进入其部分。如果需求仍然不清楚，请使用这些选项提出一个多项选择问题，然后仅回答他们选择的部分：

- 开始设置
- 使用 `/poteto-mode` 启动任务
- 根据情况选择技能
- 修复出错的运行
- 使 pstack 成为我自己的

检查改变答案的状态，并仅在改变时提及它：

- 没有pstack设置文件（Cursor中的`~/.cursor/rules/pstack-models.mdc`，Claude Code中的`~/.claude/rules/pstack-models.md`，其他运行环境中的`~/.agents/pstack-models.md`）意味着`/setup-pstack`尚未为该用户运行，因此每个角色都使用其默认模型。
- 项目中没有 `verify-*` 技能或其他应用程序运行环境意味着代理没有脚本方式来驱动应用程序。当问题是关于证明更改有效时，请提及 `/create-verification-skill`。
- 项目中没有形式化验证技能意味着没有检查任何属性是否超出了测试范围。当问题涉及竞态、不变量或其他测试很少覆盖的情况时，请提及 `/create-formal-verification-skill`。若已有形式化验证技能，而所覆盖的代码在技能记载的最后同步提交后发生变更，且问题涉及这些代码时，请提及 `/maintain-formal-verification-skill`。

当模型规则缺失并且很重要时，询问用户是否想立即为每个角色选择一个模型以及推理预算。当用户是新用户时，问题是关于设置或成本，或者答案取决于运行的模型，这一点很重要。每次聊天最多询问一次。如果需求也不清楚，请将两个问题一起提出。提供两种选择：

- 现在：让他们输入 `/setup-pstack`，并回答他们的问题。
- 稍后：回答他们的问题，并添加一行，说明每个角色都保留其默认模型，直到运行 `/setup-pstack`。

<a id="get-set-up"></a>
## 开始设置

1. 在聊天中使用 `/add-plugin pstack` 进行安装，或从侧边栏中的“自定义”进行安装。在Cursor之外，运行`npx skills add backnotprop/pstack`并选择技能。
2. 运行[`/setup-pstack`](../setup-pstack/SKILL.md)。它要求推理预算，将模型映射到每个角色，并编写规则。该规则适用于新的聊天。然后，它会分别提供一次来为项目生成验证技能和形式化验证技能，除非项目已经有一个。
3. 使用 `/poteto-mode`、目标和可以通过或失败的检查开始一个实际任务。

在用户调用技能之前，安装不会改变任何内容。仅 `/setup-pstack` 从用户的话语中加载。 [README](../../README.md)和[指南第1页](../../docs/guide/01-setup.md)有详细信息。按照 [`references/prompting.md`](references/prompting.md) 向他们提出第一个提示。

如果担心成本，请说明token的去向以及如何减少支出。 pstack 在子代理和审查小组上花费额外的token。重新运行 `/setup-pstack` 并选择预算较小或更便宜的模型。设置为 `auto` 或 `inherit-parent` 的角色在聊天模型上运行，这样当聊天在 Auto 或更便宜的模型上运行时可以节省令牌。较短的评审小组列表运行较少的子代理，每个条目一个。将 `/poteto-mode` 留给需要严谨的工作。

pstack 是为 Cursor 构建的，它还与 `/plugin marketplace add cursor/plugins` 一起安装在 Claude Code 中，再运行 `/plugin install pstack@cursor-plugins`。其中，每个命令都采用 `pstack:` 前缀，例如 `/pstack:poteto-mode`。 [Claude Code 适配器](../../docs/harness/claude-code.md) 映射 Cursor 名称，并且需要仅使用 Cursor 功能的步骤（例如 Bugbot 或自动化）将通过一行注释跳过。

该镜像的技能也适用于通过 `npx skills add backnotprop/pstack` 的其他运行环境（Claude Code、Codex、Pi、OpenCode 等）。 [`poteto-mode`](../poteto-mode/SKILL.md) 的运行环境部分将 Cursor 的子代理、提问工具、对话记录及设置路径映射到运行环境自己的路径。自定义模式和 `/loop` 是 Cursor 功能。

<a id="start-a-task-with-poteto-mode"></a>
## 使用 `/poteto-mode` 启动任务

`/poteto-mode` 将任务与操作手册相匹配，将操作手册的步骤复制到待办事项列表中，并根据步骤需要运行其他技能。一个好的提示会说明目标以及如何告诉它已经完成。它没有列出技能，因为手写的序列往往会删除或重新排序操作手册将保留的步骤。帮助用户措辞前，请先阅读 [`references/prompting.md`](references/prompting.md)。 [指南第2页](../../docs/guide/02-poteto-mode.md)有示例。

`/poteto-mode` 是否保持开启取决于用户如何启动它：

- 输入 `/poteto-mode` 会将技能附加到一条消息中。随着聊天的进行，它会逐渐消失。
- Mac 上的 Option+Enter 或 Windows 上的 Alt+Enter，或从技能条目选择 Use as Mode，使其成为自定义模式。它会在每个回合中保持在上下文中，直到用户退出该模式，日常闲聊回合不会应用该模式。
- Cursor 的文档列出了代理窗口和 CLI 中的自定义模式。在其他地方，使用 `/poteto-mode` 开始每个新任务。

当出现此问题时，请链接[Cursor 的技能文档](https://cursor.com/docs/skills)。聊天中，“新任务”让模式匹配了新鲜的操作手册。 `/poteto-mode` 已将 `poteto-agent` 用于其操作手册步骤生成的子代理。要从您自己的子代理获得相同的样式，请使用 `subagent_type: "poteto-agent"` 生成它。

<a id="pick-a-skill"></a>
## 选择一个技能

默认答案是 `/poteto-mode`，它会在其步骤需要时运行大多数其他答案。当用户想要的东西比操作手册给出的更多或更少时，直接命名技能。在推荐该技能之前先阅读该技能，并给出一个示例提示。

|用户想要|技能|
|---|---|
|严谨地完成任何不平凡的任务 | [`/poteto-mode`](../poteto-mode/SKILL.md) |
|检查代理在开始之前是否了解他们的目标和问题 | [`/in-your-own-words`](../in-your-own-words/SKILL.md) |
|在发送之前，先将提示重写得更深，而不是更大：顶级专业人士会添加什么，他们的原材料和方法，以及外部检查。它返回提示但不执行任务 | [`/sharpen`](../sharpen/SKILL.md) |
|了解他们正在构建的内容的专家词汇，包括从邻近领域借用的词汇，检查每个引用的来源，并用它们重写他们的描述 | [`/reframe`](../reframe/SKILL.md) |
|了解代码现在如何工作，或者新代码应该存放在哪里 | [`/how`](../how/SKILL.md) |
|知道为什么代码是这样形成的，或者数字来自哪里 | [`/why`](../why/SKILL.md) |
| 用通俗语言理解变更或子系统 | [`/teach`](../teach/SKILL.md) |
|跟进他们自己最近在某个主题上的工作 | [`/recall`](../recall/SKILL.md) |
|以简单的文字和小视觉效果了解自上次消息以来此聊天中发生的变化，等待他们的每个项目都已列出，并且仅可从回复中确定 | [`/ketchup`](../ketchup/SKILL.md) |
|像 `/ketchup` 一样，在带字幕的幻灯片短视频中了解情况，下面以文本形式显示等待用户决定的事项 | [`/ketchup-video`](../ketchup-video/SKILL.md) |
|了解一个小的差异可能会在其自身之外造成什么破坏 | [`/blast-radius`](../blast-radius/SKILL.md) |
|在跨越函数边界的代码之前解决类型和模块形状 | [`/architect`](../architect/SKILL.md) |
|对一份简报进行多次尝试，融合成最佳方案 | [`/arena`](../arena/SKILL.md) |
|作为云代理对切片或竞速执行者运行并行检查 | [`/swarm`](../swarm/SKILL.md) |
|让不同的模型检查差异并尝试打破它 | [`/interrogate`](../interrogate/SKILL.md) |
|当存在廉价的本地测试时修复错误测试优先 | [`/tdd`](../tdd/SKILL.md) |
|将 TypeScript 规则应用于 `.ts` 或 `.tsx` 工作 | [`/typescript-best-practices`](../typescript-best-practices/SKILL.md) |
|在审阅之前删除评论，使用未撰写评论的审阅者 | [`/no-comments`](../no-comments/SKILL.md) |
|去除文字中的 AI 写作痕迹| [`/unslop`](../unslop/SKILL.md) |
|将文档、RFC、README、PR 描述或提交消息写入标准 | [`/technical-writing`](../technical-writing/SKILL.md) |
|再次听到最后一次平实的回复 | [`/bro`](../bro/SKILL.md) |
|为代理提供脚本化的方式来驱动应用程序并证明行为 | [`/create-verification-skill`](../create-verification-skill/SKILL.md) |
|让验证技能及其功能图重新与应用保持一致 | [`/maintain-verification-skill`](../maintain-verification-skill/SKILL.md) |
|形式化验证测试很少覆盖的竞态、不变量或其他属性 | [`/create-formal-verification-skill`](../create-formal-verification-skill/SKILL.md) |
| 在相关代码变更后更新形式化验证，并判断失败来自验证配置偏离还是代码缺陷 | [`/maintain-formal-verification-skill`](../maintain-formal-verification-skill/SKILL.md) |
|将 TLA+ 模型或 Lean 4 证明显示为 Mermaid 图表，以及到达每个规则突破或未经证明的差距的最短路径 | [`/statechart`](../statechart/SKILL.md) |
|在报告或采取行动之前先审查性能数据 | [`/benchmark-checklist`](../benchmark-checklist/SKILL.md) |
|进行一项大型或跨领域的变更，或者在离开后进行审查 | [`/figure-it-out`](../figure-it-out/SKILL.md) |
|在执行期间保留决策日志，并在事后查看 | [`/show-me-your-work`](../show-me-your-work/SKILL.md) |
| 为每个角色选择模型与推理预算 | [`/setup-pstack`](../setup-pstack/SKILL.md) |
|将自己的工作习惯转变为个人模式技能 | [`/automate-me`](../automate-me/SKILL.md) |
| 将已完成任务的经验落实到技能修改中 | [`/reflect`](../reflect/SKILL.md) |
|阻止代理在此存储库中重复相同的错误 | [`/correct`](../correct/SKILL.md) |
|构建一个页面，其按钮可通过 Webhook 唤醒 Grok 机器人 | [`/make-bot-ui`](../make-bot-ui/SKILL.md) |
|了解 pstack 的使用方式 | `/poteto-help` |

若相邻的某个技能目录未列在表中，请读取其前置信息，按描述判断用途。 `principle-*` 目录对应的技能见下文“原则”部分。

容易混淆的情况：

- `/how` 解释了该代码的作用。 `/why` 说明原因。 `/teach` 会运行其中一个或两个技能，并用通俗语言解释结果。
- `/arena` 为每个工人提供相同任务说明，并融合最好的部分。 `/swarm` 将工作拆成并行分片或竞速任务，并返回一份汇总报告。
- `/interrogate` 审查 diff。 `/blast-radius` 检查差异之外是否存在回归，并验证使本次变更成立的关键事实。
- `/recall` 在最近的聊天中重建上下文。 `/ketchup` 仅涵盖自用户最后一条消息以来的此聊天。恢复一个特定的聊天或分支是会话接续操作手册。
- `/figure-it-out` 设计了一种严格的运行方式。自主运行操作手册将一项任务驱动至完成状态。

不在 pstack 中：

- `/deslop`、`control-cli` 和 `control-ui` 包含在 `cursor-team-kit` 插件中。
- `/loop` 和 `/create-skill` 是 Cursor 内置功能。
- pstack 没有 `/orchestrate` 技能。如果斜杠菜单显示 `/orchestrate`，则另一个插件提供了它。

<a id="playbooks-and-principles"></a>
## 操作手册和原则

操作手册是`/poteto-mode`里面的步骤列表，不是技能，所以没有斜杠命令。在 `/poteto-mode` 中，描述任务选择一个，这些短语直接命名一个：

- “跟进此 PR”或“查看 PR 123”运行 Babysit。它驱动 PR 进入合并就绪状态并停止在那里。 只有用户明确要求合并或交付时才执行合并。
- “合并这组 PR”运行 Shipping。
- “接管这个分支”运行会话接续。
- “安全暂停”运行 Pause safely。
- “全自动处理此队列”运行 Autopilot-full。 “自动处理，但不要合并”运行 Autopilot-stack。
- “运行 eval 操作手册”运行 Eval。

如果没有 `/poteto-mode`，诸如“babysit this pr”之类的短语可以启动 Cursor 自己的技能来完成相同的工作。 [`poteto-mode`](../poteto-mode/SKILL.md)的操作手册部分列出了每个操作手册。 [指南第 6 页](../../docs/guide/06-verify-and-ship.md) 介绍了 PR 的打开、看护和合并。

pstack 没有专门的规划技能。 Cursor 的计划模式与其一起工作。对于跨阶段或堆叠 PR 的工作，向 `/poteto-mode` 索要计划会运行[多阶段计划操作手册](../poteto-mode/playbooks/multi-phase-plan.md)，该手册编写计划但不实施计划。对于设计问题，Prototype操作手册或`/architect`首先用代码解决它。

原则是 `/poteto-mode` 会阅读并在回复中引用的单规则技能。用户很少调用它。相反，他们用名称来引导，就像“应用证明它有效。向我展示真实的输出”。键入 `/principle-<name>` 仍会按需加载一个。 [指南第 8 页](../../docs/guide/08-principles.md) 列出了它们。

<a id="fix-a-run-that-went-wrong"></a>
## 修复出错的运行

|症状|修复|
|---|---|
|该模式在几轮后停止应用 |它是用 Enter 开始的。将其作为自定义模式启动，或使用 `/poteto-mode` 启动每个任务。 |
|一个问题被视为上一个任务的下一步 |说“新任务”，或者说该回合不需要该模式。 |
|选择新模型没有效果 | `/setup-pstack` 中的规则适用于新聊天。开始一个。 |
|运行成本超出预期|请参阅“设置”下的成本段落。 |
|技能无法自行加载 |仅 `/setup-pstack` 从用户的话语中加载。其他技能会在用户键入它们或 `/poteto-mode` 运行它们时加载，并且不会运行所有技能。 |
|并行代理相互覆盖 |为每个代理提供自己的工作树，或者将它们作为云代理运行，每个代理都有自己的机器。 |
|通宵运行，但没有完成任何事项 | `/loop` 需要一个可以通过或失败的检查，而不是持续时间。请参阅[指南第 7 页](../../docs/guide/07-overnight.md)。 |
|仅因构建通过就声称任务成功|询问真实的命令、流程、存储值或配置文件。这就是 prove-it-works 原则。 |

对于偏离目标的执行，[`references/prompting.md`](references/prompting.md) 有一句话纠偏提示。 [指南第10页](../../docs/guide/10-recipes-and-pitfalls.md)有更多的陷阱和值得复制的提示。

<a id="make-pstack-my-own"></a>
## 使 pstack 成为我自己的

- [`/automate-me`](../automate-me/SKILL.md) 从用户自己的历史记录中起草个人模式技能，与 `/poteto-mode` 一起使用。
- [`/reflect`](../reflect/SKILL.md) 在会话结束后，将经验转为经用户批准的技能修改。
- `/poteto-mode 为 <workflow> 编写技能` 会运行技能编写操作手册。 eval 操作手册对技能变更进行盲测。
- 行为异常的技能应在独立 PR 中修复，不混入暴露该问题的功能开发。

[指南第 9 页](../../docs/guide/09-make-it-yours.md) 涵盖了其中的每一项。

<a id="reply"></a>
## 回复

以答案为主导。 最多在代码块中给出一个适用的示例提示，改编自 [`references/recipes.md`](references/recipes.md) ，随后附上该文件的链接。保持简短，除非用户要求完整指引。
