<!-- mirror:start — 本段为镜像专用说明；mirror:end 后为上游 README 的中文版本。同步方法见 MIRROR.md。 -->
<h1 align="center">pstack — 独立镜像</h1>

<p align="center">
  <a href="https://github.com/cursor/plugins/tree/main/pstack">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="mirror-assets/header-dark.svg">
      <img src="mirror-assets/header-light.svg" width="100%" alt="cursor/plugins/pstack 与该镜像 backnotprop/pstack 保持同步。 npx skills add backnotprop/pstack 将其安装到 Claude Code、Codex、Pi、Cursor、OpenCode 等代理中。">
    </picture>
  </a>
</p>

<p align="center">
  <b>镜像</b> Poteto 的 cursor/plugins/pstack 独立镜像，持续与上游同步。由 Plannotator 赞助。
</p>

<p align="center">
  <a href="https://github.com/backnotprop/plannotator"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="mirror-assets/sponsor-plannotator-dark.svg">
    <img src="mirror-assets/sponsor-plannotator-light.svg" width="48%" alt="由 Plannotator 赞助">
  </picture></a>
  <a href="https://plannotator.ai/inbox/"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="mirror-assets/sponsor-inbox-dark.svg">
    <img src="mirror-assets/sponsor-inbox-light.svg" width="48%" alt="立即尝试 Plannotator Inbox">
  </picture></a>
</p>

<p align="center">
  Poteto 使用的 bro 技能由我创建，作者为 <a href="https://github.com/backnotprop/bro">backnotprop/bro</a>
</p>

<a id="install"></a>
## 安装

pstack 是普通 [Agent Skills](https://agentskills.io) (`skills/<name>/SKILL.md`) 的文件夹。您不需要 [Cursor](https://github.com/cursor/plugins/tree/main/pstack)。 [`skills` CLI](https://skills.sh) 将它们安装到 Claude Code、Codex、Pi、Cursor、OpenCode 和其他代理中：

```bash
npx skills add backnotprop/pstack
```

CLI 在列表中显示您可以搜索的每项技能。选择您想要的技能，然后选择您的代理。

<a id="skills"></a>
## 技能

Cursor 的原始 README 是[本页下方](#pstack)。

这些技能不会调用其他 pstack 技能，因此每一项都单独起作用：

`unslop`, `bro`, `how`, `why`, `tdd`, `typescript-best-practices`, `arena`, `swarm`, `interrogate`, `reflect`, `show-me-your-work`, `figure-it-out`, `automate-me`, `correct`, `benchmark-checklist`, `in-your-own-words`, `sharpen`, `reframe`, `statechart`

有些技能调用其他技能。将它们安装在一起：

|技能|还安装 |
|---|---|
| `teach` | `how`, `why` |
| `technical-writing` | `unslop` |
| `architect` | `arena` |
| `blast-radius` | `arena`, `how`, `why`, `unslop` |
| `create-verification-skill` | `maintain-verification-skill` |
| `create-formal-verification-skill` | `maintain-formal-verification-skill`, `statechart` |
| `ketchup` | `bro` |
| `ketchup-video` | `ketchup`, `bro` |
| `poteto-mode` |所有 `principle-*` 技能和大多数其他技能 |
| `poteto-help` |您需要帮助的技能 |

产生子代理的技能指向 `poteto-mode` 的子代理部分来选择每个子代理的推理级别。如果没有 `poteto-mode`，他们将使用默认的推理级别。

<a id="what-this-mirror-changes"></a>
## 此镜像的改动

许多技能是 Cursor 特定的。这些内容已改写为可适配不同运行环境的形式。

Codex 忽略 `disable-model-invocation: true` 标记，该标记使大多数 pstack 技能无法运行，除非您调用它们。因此，每项带此标记的技能还会得到一个 `agents/openai.yaml`，它告诉 Codex 相同的事情。该技能不在 Codex 的启动提示中，并且 `$skill` 仍然运行它。 ([#26](https://github.com/backnotprop/pstack/issues/26))

此镜像还保留了两项尚未合入上游的社区修复：

- `no-comments` 在无法核实外部规则（依赖、平台或协议）时，会保留相关注释并标记待审，而不是删除；评审被拒绝也不再中止整个流程。([#14](https://github.com/backnotprop/pstack/issues/14))
- `watch-pr` 不再将来自分叉的拉取请求添加到监视的堆栈中，因此来自分叉仓库的评审评论不会进入代理的上下文，并且它会在打印之前从审阅路径、作者和评论文本中删除控制字符。来自 [cursor/plugins#1194](https://github.com/cursor/plugins/pull/1194) 的补丁。 ([cursor/plugins#1193](https://github.com/cursor/plugins/issues/1193))
## 架构与设计资料

[架构与设计说明](docs/explainers/pstack-architecture.md) · [浏览器阅读版](docs/explainers/pstack-architecture.html) · [总体架构图](docs/explainers/assets/pstack-architecture/system.svg) · [Mermaid 源文件](docs/explainers/assets/pstack-architecture/system.mmd)

<!-- mirror:end -->

---

<a id="pstack"></a>
# pstack

[参见Pstack博客](https://x.com/poteto/article/2094457600259842065?lang=en)

我是[poteto](https://x.com/poteto)。我不是总裁或首席执行官，但我在 Meta、Netflix 和 Cursor 处理过数百万行代码。我也是 React 核心团队的一员，帮助构建和维护 React 编译器。

人们越来越认为人工智能编写了太多的垃圾代码。我同意。我不想像一个由 20 名粗制滥造者组成的团队那样进行交付。没有质量的产量不是我所渴望的目标。要想走得快，就先走深。

**pstack 是我的答案。** 这些与我每天在 Cursor 上发布高质量代码所使用的技能相同。这使得 cursor 成为一个真正的工程团队。目标不是让代码行数最大化，事实上恰恰相反。 pstack 帮助您编写更少但质量更高的代码。

**pstack 为您提供无所畏惧的并行性。** 当您可以深入研究一个代理并相信它能够编写良好的、可验证的代码时，您就可以真正充满信心地进行并行化。使用 `poteto-mode` 启动多个代理，并相信他们会在工作中应用严格的工程原理。

**Cursor 让您兼得各家模型之长。** 每个前沿模型都有其优点和缺点。使用带有 pstack 的任何模型。事实上，我的许多技能都使用多模型工作流程来利用每个模型的独特优势。

分叉它。改进它。让它成为你的。欢迎 PR！

<a id="install-1"></a>
## 安装

```bash
/add-plugin pstack
```

在 Claude Code 中：

```bash
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

Claude Code 默认关闭第三方市场的自动更新，因此 pstack 保留在您安装的版本上。要打开它，请运行 `/plugin`，打开 **marketplaces** 选项卡，选择 `cursor-plugins`，然后选择 **enable auto-update**。要手动更新一次，请运行 `claude plugin update pstack@cursor-plugins`。

Claude Code 为插件命令和代理名称添加前缀，因此 `/poteto-mode` 是 `/pstack:poteto-mode`。 [Claude Code 适配器](./docs/harness/claude-code.md) 映射所有其他 cursor 名称。在 Claude Code 中，`/pstack:setup-pstack` 将您的模型选择写入 `~/.claude/rules/pstack-models.md`，并且需要仅使用 cursor 功能的步骤（例如 bugbot 或自动化）将通过一行注释跳过。

Claude Code 从存储库根目录的 [`harness/pstack/`](https://github.com/cursor/plugins/tree/main/harness/pstack) 安装生成的 pstack 副本，包括本自述文件和指南。更改 pstack 后，从存储库根运行 `node scripts/generate-pstack-harness-trees.mjs` 并提交结果。当生成的副本已过期时，ci 会失败。

<a id="get-started"></a>
## 开始使用

两步：

1. 运行 [`/setup-pstack`](./skills/setup-pstack/SKILL.md)，选择推理预算，然后选择您想要的模型。
2. 每当你做任何需要严谨的事情时，请使用[`/poteto-mode`](./skills/poteto-mode/SKILL.md)。

新来的？ [pstack 指南](./docs/guide/README.md) 将引导您完成第一个实际任务，从设置和提示到验证和夜间运行。卡住了，或者不确定哪个技能适合？询问[`/poteto-help`](./skills/poteto-help/SKILL.md)。

就是这样。其他技能是根据情况而定的，模式技能会根据需要为您使用它们。默认情况下，编码执行者（功能、重构、缺陷修复、性能、迭代优化）、文字表达和判断角色使用 Opus 5.5，推理级别为 xhigh，并且没有角色运行在 xhigh 之上。在审查小组之外，Fable 5.2 仅在你明确指定它时或在 Opus 5.5 针对同一任务说明的两次运行均未通过检查后运行。默认面板为 fable 5.2 / opus 5.5 / gemini 4 neon。 [`/setup-pstack`](./skills/setup-pstack/SKILL.md) 更改其中任何一个。

<a id="usage"></a>
## 用法

在任务开始时使用 [`/poteto-mode`](./skills/poteto-mode/SKILL.md)。它会读取您的请求，从一组操作手册中进行选择，并根据步骤需要运行其他技能。

在键入任务之前，从 `/` 菜单中选择 `/poteto-mode`，以便 cursor 将技能附加到消息中。

<a id="just-use-poteto-mode"></a>
### 只需使用[`/poteto-mode`](./skills/poteto-mode/SKILL.md)

这个技能是主要的捷径。每当我需要代理进行严格的工程工作时我都会使用它。它附带二十二份操作手册：

```
/poteto-mode 这个 PR 有个不易察觉的缺陷：即使空闲时，滚动位置仍每 750 毫秒漂移一次。
先复现，再修复并验证。
```

```
/poteto-mode 我要去睡觉了。即使 CI 偶发失败，也要完成堆叠式 PR 的合并。我希望在早上之前全部合并。
```

<details>
<summary>全部二十二份操作手册</summary>

| 操作手册 |对于 |
|---|---|
| [调查](./skills/poteto-mode/playbooks/investigation.md) |只读问题。 x 是如何工作的，为什么 y 是这样构建的，我们确定吗？ |
| [错误修复](./skills/poteto-mode/playbooks/bug-fix.md) |复现缺陷，找出根因，并使用运行时证据进行修复。 |
| [性能](./skills/poteto-mode/playbooks/perf-issue.md) |追踪测得的缓慢程度并根据基线进行改进。 |
| [爬山](./skills/poteto-mode/playbooks/hillclimb.md) |围绕目标持续、科学地改进单一指标：逐个检验假设，对比前后测量结果，每项接受的改进单独提交。 |
| [运行时取证](./skills/poteto-mode/playbooks/runtime-forensics.md) |通过运行时观测手段诊断实时症状（泄漏、空闲时 CPU 空转、故障）。 |
| [轨迹分析](./skills/poteto-mode/playbooks/trace-forensics.md) |诊断捕获的分析产物（cpuprofile、trace、spindump、堆快照）。 |
| [功能开发](./skills/poteto-mode/playbooks/feature.md) |先明确数据结构，再构建新增或调整后的行为。 |
| [重构](./skills/poteto-mode/playbooks/refactoring.md) |调整结构或数据形态，同时保持行为不变。 |
| [原型](./skills/poteto-mode/playbooks/prototype.md) |用一次性原型以低成本辅助设计或行为决策，或通过实际观察解决可实验验证的分歧。 |
| [视觉一致性](./skills/poteto-mode/playbooks/visual-parity.md) |两种实现之间的像素精确 ui 等效性。 |
| [编写技能](./skills/poteto-mode/playbooks/authoring-a-skill.md) |编写或编辑 SKILL.md。 |
| [评估](./skills/poteto-mode/playbooks/eval.md) |测试技能或提示变化如何影响代理行为，盲测。 |
| [PR 跟进](./skills/poteto-mode/playbooks/babysit.md) |驱动 pr 或堆栈准备合并：冲突、审查线程、ci。 |
| [交付](./skills/poteto-mode/playbooks/shipping.md) |独立验证绿色堆栈，然后默认通过 github 或可用的Origin自下而上地合并从底部开始连续通过验证的 PR。 |
| [自主运行](./skills/poteto-mode/playbooks/autonomous-run.md) |不间断地完成一项漫长的任务。 |
| [自动驾驶仪-完整](./skills/poteto-mode/playbooks/autopilot-full.md) |为每个独立 PR 分配一名负责代理，一直推进到合并。验证小组会检查每个完成编码的 HEAD 提交，并且此后每次修改补丁都会重新接受检查。 |
| [自动驾驶仪堆栈](./skills/poteto-mode/playbooks/autopilot-stack.md) |采用 Autopilot-full 流程，但不执行合并。构建并验证 PR 供使用者审查和合并，只将 PR 堆叠在它实际依赖的 PR 上。 |
| [会话接续](./skills/poteto-mode/playbooks/session-pickup.md) |恢复或接管前任代理的进行中工作。 |
| [安全暂停](./skills/poteto-mode/playbooks/pause-safely.md) |彻底暂停进行中的工作，以便稍后恢复。 |
| [多阶段计划](./skills/poteto-mode/playbooks/multi-phase-plan.md) |跨阶段或堆叠 PR 的工作。 |
| [工作树清理](./skills/poteto-mode/playbooks/worktree-cleanup.md) |在通过安全检查后，清理已合并或弃用的工作树与陈旧 iOS 模拟器，回收磁盘空间。 |
| [打开PR](./skills/poteto-mode/playbooks/opening-a-pr.md) |使用 Conventional Commits 格式的标题和简报式正文，从小而有序的提交创建可供审查的 PR；由其余操作手册在末尾调用。 |

</details>



当调用它时：

1. 将您的任务与[操作手册](./skills/poteto-mode/playbooks/)匹配，并打开一个待办事项列表，前几项逐字复制匹配手册的步骤。
2. 在各步骤触发时调用相应技能。
3. 为消费者和维护者编写去除空话的回复。

完整的规则和操作手册位于[`skills/poteto-mode/SKILL.md`](./skills/poteto-mode/SKILL.md)。

要保持 [`/poteto-mode`](./skills/poteto-mode/SKILL.md) 跨回合打开，请从 `/` 菜单中选择它，然后按 option+enter (mac) 或 alt+enter (windows) 而不是 Enter。这使其成为[自定义模式](https://cursor.com/docs/skills#using-a-skill-as-a-custom-mode)，cursor 在代理窗口和 cli 中提供该模式。它每回合都会保留在上下文中，直到您退出该模式。普通 Enter 只将技能附加到一条消息。

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 与 cursor 的 `/loop` 命令配合得非常好。您可以让 cursor 工作数小时而不牺牲严谨性。

<a id="skills-1"></a>
## 技能

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 在步骤需要时为您运行其中的大部分（`why`、`architect`、`arena`、`swarm`、`interrogate`、`unslop`、 `no-comments`、`technical-writing`、`tdd` 及原则）。下表适用于您直接想要一个的情况：

```
/how 我们如何取消运行中的任务？逐个查找待取消任务时，是否会产生 n+1 查询？
```

```
/interrogate 审查这个 PR。
```

<details>
<summary>所有技能</summary>

| 技能 | 使用场景 |
|---|---|
| [`/poteto-mode`](./skills/poteto-mode/SKILL.md) |任何重要任务的默认入口点。 |
| [`/poteto-help`](./skills/poteto-help/SKILL.md) |您是 pstack 的新手，或者不确定哪种技能、操作手册或原则适合。找出您想要做什么，回答该部分，然后提示您输入。仅当您键入 `/poteto-help` 时运行。 |
| [`/in-your-own-words`](./skills/in-your-own-words/SKILL.md) |您希望代理在开始工作前复述你的目标与问题。仅当您键入 `/in-your-own-words` 时运行。 |
| [`/sharpen`](./skills/sharpen/SKILL.md) |在发送之前，您希望得到更深入而不是更大的提示：顶级专业人士会做什么您没有要求的事情，他们会从哪里开始，他们的方法和工具，以及外部检查结果是否正确。交回重写的提示，该提示要求代理对实验可以解决的任何选择进行原型设计，并将产品和偏好选择留给您。不执行任务。仅当您键入 `/sharpen` 时运行。 |
| [`/reframe`](./skills/reframe/SKILL.md) |你无法说出你正在构建的东西的名称，因此你无法向代理明确询问。从您的文件和您自己的话开始。如果他们可以描述多个问题，它会列出可能的两到三个问题，并给出区分这些问题的征兆，并选择最有可能的问题。然后它会给出 8 到 12 个专家术语，按照它们对您构建的内容的改变程度进行排名，每个术语都与它命名的描述部分以及它检查的链接的真实项目相关联。借用 2 或 3 个相邻领域的术语，这些术语以其他名称解决了相同的问题，说明每个类比在哪里出现问题，然后用新单词重写您的描述。仅当您键入 `/reframe` 时运行。 |
| [`/how`](./skills/how/SKILL.md) |您想要了解子系统如何工作。 |
| [`/why`](./skills/why/SKILL.md) |你想知道为什么要这样建造一些东西。来自记录的答案，而不是代码：引入它的提交和PR讨论以及后来的每次更改，以及当该线索很薄弱时的其他来源。引用作者所写的内容，标记自己的推论，并说出记录没有回答的内容。 |
| [`/recall`](./skills/recall/SKILL.md) |您正在开始或恢复工作，并希望根据您自己的聊天历史记录和共享记录重建某个主题的最近上下文，并作为一份紧凑的当前状态摘要传回。 |
| [`/ketchup`](./skills/ketchup/SKILL.md) | 用通俗文字与小型图示了解此聊天自上次消息以来的进展，列出所有待你决定的事项，提供足够信息让你仅凭回复作决定，即使回复因此变长。 |
| [`/ketchup-video`](./skills/ketchup-video/SKILL.md) | 将 `/ketchup` 进展汇报制作成带字幕的幻灯片短视频，并在下方以文字列出待你决定的事项。 |
| [`/blast-radius`](./skills/blast-radius/SKILL.md) | 检查看似很小的改动还可能影响哪里，并运行代码证明使该改动安全的关键事实。 |
| [`/architect`](./skills/architect/SKILL.md) |您将要编写跨越函数边界的代码，并希望首先确定调用者的用法、类型和模块形状。 |
| [`/arena`](./skills/arena/SKILL.md) |你想要对同一件事进行 N 次并行尝试，然后抓住每件事中最好的部分。 |
| [`/swarm`](./skills/swarm/SKILL.md) | 需要 N 名执行者并行处理不同分片或竞赛方案，最后汇总成一份报告。 |
| [`/interrogate`](./skills/interrogate/SKILL.md) |你有一个差异，并希望不同的模型尝试打破它，只保留运行证明的结果。 |
| [`/automate-me`](./skills/automate-me/SKILL.md) |您想要自己的 `-mode` 技能，该技能是根据您的实际工作方式起草的。 |
| [`/make-bot-ui`](./skills/make-bot-ui/SKILL.md) | 需要通过 Webhook 按钮唤醒 Grok Bot 的页面或看板，并处理发送者密钥交接与 Tailscale 访问。 |
| [`/setup-pstack`](./skills/setup-pstack/SKILL.md) | 选择 pstack 每个角色使用的模型；检测可用模型并写入配置规则。 |
| [`/reflect`](./skills/reflect/SKILL.md) | 完成较长任务后，希望把可复用的做法沉淀为技能修改。 |
| [`/correct`](./skills/correct/SKILL.md) |你不断地纠正代理的同样错误。挖掘错误类别的历史记录，在有效的最高级别修复每个错误类别（架构，然后是类型、lint 和 ci，然后是测试，最后是文档），并保留一个表，将每个规则与其强制执行机制配对。 |
| [`/teach`](./skills/teach/SKILL.md) |您想要真正了解变更或子系统，而不仅仅是对其进行总结。运行 `/how` 和 `/why`并编织一个简单的解释，一个图表一个图表地构建。 |
| [`/tdd`](./skills/tdd/SKILL.md) |你正在修复一个错误，并且有一个成本较低的本地测试路径。首先编写失败的测试，然后编写修复。 |
| [`/benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) |您运行了基准测试或测量了加速或回归。在报告或采取行动之前审查数字（限制器、调整、错误、重复运行、端到端相关性）。 |
| [`/no-comments`](./skills/no-comments/SKILL.md) | 审查前清理注释：启动 Comment Sicko，修复接受的问题，并提出将注释声称的约束编码到结构中的方案。 |
| [`/typescript-best-practices`](./skills/typescript-best-practices/SKILL.md) | 阅读或编辑 TypeScript 时，将类型系统纪律落实为具体语法规则。 |
| [`/figure-it-out`](./skills/figure-it-out/SKILL.md) | 现有操作手册均不适用，需要为任务设计严谨且可审计的执行流程。 |
| [`/show-me-your-work`](./skills/show-me-your-work/SKILL.md) |你想要一个可审查的决策轨迹。将决策记录到您可以提交的 tsv。 |
| [`/create-verification-skill`](./skills/create-verification-skill/SKILL.md) |您的项目没有脚本化的方式来证明应用程序的行为。针对任何语言或平台，使用功能映射生成项目本地验证技能。 |
| [`/maintain-verification-skill`](./skills/maintain-verification-skill/SKILL.md) | 验证技能的功能映射已偏离应用：先并行审查源码，再实际操作一遍，至多提交一个包含已验证修正的 PR。 |
| [`/create-formal-verification-skill`](./skills/create-formal-verification-skill/SKILL.md) | 测试难以覆盖会破坏并发竞争、重试、状态机、解析器或不安全代码的情况。使用适合的工具验证一项性质，并生成项目本地技能供每次改动后复验。 |
| [`/maintain-formal-verification-skill`](./skills/maintain-formal-verification-skill/SKILL.md) |您的形式化验证涵盖的代码自上次检查以来已发生更改。更新模型、运行环境或属性以匹配代码，重新运行，并说明每次失败是验证中的漂移还是代码中的错误。 |
| [`/statechart`](./skills/statechart/SKILL.md) |拥有该行为的人需要查看它，而不是阅读规范。检查 tla+ 模型，绘制用户所看到的Mermaid状态图，标记每个违反规则的状态，并给出每个状态的最短路径。 |
| [`/unslop`](./skills/unslop/SKILL.md) | 清理文字中的 AI 写作痕迹。 |
| [`/bro`](./skills/bro/SKILL.md) |你希望用简单的人类语言重述最后一条信息，而不是行话。 |
| [`/technical-writing`](./skills/technical-writing/SKILL.md) |文档、RFC、自述文件、PR 描述、提交消息的分层文档标准（Diátaxis + Google 开发人员风格 + STE + 全球英语）。 |

</details>



<a id="examples"></a>
### 例子

大多数情况下，我在任务开始时输入 [`/poteto-mode`](./skills/poteto-mode/SKILL.md) 并让它路由到操作手册。其他技能会根据步骤需要而触发。少数技能我会直接调用。


<details>
<summary>全部示例</summary>

```
错误修复：/poteto-mode 这个 PR有一个微妙的错误，滚动甚至每 750 毫秒就会漂移一次
                   闲置时。首先重现，然后修复并验证。
perf: /poteto-mode 即使我们进行虚拟化，加载一个大列表也需要一两秒的时间。
                   运行 cpu 跟踪并告诉我原因。
功能：/poteto-mode 在功能开关后面构建一个小功能。验证它是否真的有效。
原型：/poteto-mode 构建了两个 Markdown 渲染器原型，以便我们进行比较。
                   为每个生成一个代理。
多阶段：/poteto-mode 将这些技能开源为插件。无内部泄漏，工作正常
                   在临时目录中，首先显示依赖关系图。
通宵执行：/poteto-mode 我要去睡觉了。即使 CI 偶发失败，也要完成堆叠式 PR 的合并。我想要
                   早上之前全部合并。
PR 跟进：/poteto-mode 检查 pr 123。有什么未完成的吗？
视觉一致性：/poteto-mode 当此标志打开时，行间距太高。第二张图片
                   是正确的。重现并修复直到匹配。
弄清楚：/poteto-mode 我要离开。从同步存储中迁移每个调用者
                   到新的异步，保持行为相同。我想相信它已经完成了
                   就在我回来的时候。
如何：/how 我们要取消运行吗？当我们查找每一次要取消的运行时，我们是否有n+1？
为什么：/why 这个功能开关还没有打开吗？
架构师：设计这套观测机制，确保高信噪比且无误报。先用 /architect
                   完成设计。
竞技场：/arena 按照我的提示逐字前往竞技场。我想比较他们的建议
                   和你的。
swarm：/swarm 根据 check.sh 检查 packages/ 下的每个包。每个包一名执行者。
                   汇总一份报告。
询问：/interrogate 审查这个 PR。
tdd：/tdd 实现
unslop：我们可以unslop并收紧新的变化吗？
复盘：/reflect 时间太长了。捕捉我们学到的东西，这样下次运行就不会
                   重复一遍。
纠正：/correct
向我展示你的工作：/show-me-your-work 保留决策轨迹，我回来后可以查看。
定制模式：/automate-me
help: /poteto-help 我应该使用哪种技能来审查这个分支？
```

</details>

<a id="the-poteto-agent-and-comment-sicko-subagents"></a>
## `poteto-agent` 和 Comment Sicko 子代理

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 在接收它的聊天中运行。该聊天拥有操作手册、待办事项列表和所有子代理的启动。

pstack 还提供 [`subagent_type: "poteto-agent"`](./agents/poteto-agent.md) 作为运行期间启动的执行子代理的包装器。在进行任何工作之前，它会完整读取 `poteto-mode`，包括其内联原则索引。改用 `generalPurpose` 会跳过这次读取，导致执行偏离要求。不要生成 `poteto-agent` 来运行操作手册本身。

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 和 [`subagent_type: "poteto-agent"`](./agents/poteto-agent.md) 通过同一包装器进行路由。

pstack 还附带 [Comment Sicko](./agents/comment-sicko.md)，这是一个只读注释审阅者，可用作 `subagent_type: "comment-sicko"`。通常通过 [`/no-comments`](./skills/no-comments/SKILL.md) 调用它，而不是直接调用它。

<a id="principles"></a>
## 原则

二十四项简短技能，每项对应一条原则。 `poteto-mode` 内联索引它们并在任务启动时读取该索引。提供独立文件后，其他技能便能按名称引用原则，索引也能指向每条原则的完整规则。

<details>
<summary>全部二十四条原则</summary>

|原则|组 |规则|
|---|---|---|
| [精简协议](./skills/principle-laziness-protocol/SKILL.md) |核心|偏向于删除和解决问题的最小改变。 |
| [基础思考](./skills/principle-foundational-thinking/SKILL.md) |核心|在编写逻辑之前应用：选择核心类型和数据结构，对脚手架与功能工作进行排序，询问并发参与者共享什么。获得正确的数据结构，以便下游代码变得显而易见。 |
| [从第一性原理重新设计](./skills/principle-redesign-from-first-principles/SKILL.md) |核心|重新设计，就好像需求从第一天起就是一个基本假设，而不是事后硬加到现有结构上。 |
| [检验前提](./skills/principle-attack-the-premise/SKILL.md) |核心|当共享一个前提的两个或多个修复程序未能通过同一检查门槛时适用。写下前提并直接测试它，然后再编写另一个假设它的修复程序。 |
| [先减后加](./skills/principle-subtract-before-you-add/SKILL.md) |核心|首先删除多余负担、冗余验证器和存根引用，然后在更简单的基础上进行构建。 |
| [降低阅读负担](./skills/principle-minimize-reader-load/SKILL.md) |核心|计算问题和答案之间的层次，以及读者头脑中的隐藏状态；折叠单调用者包装器并缩小可变范围。 |
| [面向结果的执行](./skills/principle-outcome-oriented-execution/SKILL.md) |核心|在具有明确阶段边界的计划重写和迁移期间应用。收敛于目标架构；不要使用一次性兼容性代码来保留平滑的中间状态。 |
| [体验优先](./skills/principle-experience-first/SKILL.md) |核心|选择用户满意度而不是实施便利性；宁可交付较少但打磨完善的功能，也不交付更多粗糙的功能。 |
| [充分探索设计空间](./skills/principle-exhaust-the-design-space/SKILL.md) |核心|构建 2—3 个候选原型，在选定方案前并排比较。 |
| [先构建高效工具](./skills/principle-build-the-lever/SKILL.md) |核心|适用于任何重要的工作，而不仅仅是批量工作：编辑、迁移、分析、检查。构建执行此操作或证明此操作的工具（codemod、脚本、生成器或您的子代理遵循的技能），而不是手动工作。该工具是审阅者可以重新运行的产物。 |
| [对领域建模](./skills/principle-model-the-domain/SKILL.md) |架构 |将域编码为结构而不是分散的条件。 |
| [边界纪律](./skills/principle-boundary-discipline/SKILL.md) |架构 |将防御性检查集中在系统边界（CLI、配置、网络、外部 API）；信任内部类型并将业务逻辑保留在纯函数中。 |
| [类型系统纪律](./skills/principle-type-system-discipline/SKILL.md) |架构 |使非法状态无法表示，为基础类型增加语义标记，在边界处解析外部数据，穷尽处理所有变体，从权威 Schema中派生。 |
| [使操作幂等](./skills/principle-make-operations-idempotent/SKILL.md) |架构 |无论之前的运行是否只完成一部分，都会收敛到相同的最终状态。 |
| [迁移调用者，然后删​​除旧版 API](./skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md) |架构 |迁移调用者并在同一轮删除旧 API，而不是保留兼容性层。 |
| [串行化共享状态之前先分离](./skills/principle-separate-before-serializing-shared-state/SKILL.md) |架构 |先消除共享；只有“唯一共享写入者”确为不变量时，才从结构上串行化。 |
| [证明它有效](./skills/principle-prove-it-works/SKILL.md) |验证|在完成任务后、宣布完成前应用。根据真实产物进行验证（运行功能、读取实际值、检查差异），而非间接指标、自我报告或“能编译”。 |
| [修复根因](./skills/principle-fix-root-causes/SKILL.md) |验证|将每个症状追溯到系统出错的第一个地方并在那里修复。只有防御性检查处理的是合法状态时，它才算修复。 |
| [按可验证单元顺序推进](./skills/principle-sequence-verifiable-units/SKILL.md) |验证|适用于多步骤工作（扫描、迁移、类似编辑的运行）以及如何堆叠提交和 PR。将工作分解为小单元，每个单元都以可验证的状态结束，在下一个之前检查每个单元，合理安排交付顺序，使审阅者能逐步验证。 |
| [测试行为而非实现](./skills/principle-test-behavior-not-implementation/SKILL.md) |验证|当您编写、更改或保留测试时应用。断言代码的用户可以观察到什么，因此当该行为中断时测试会失败，而当仅内部发生变化时测试会保持通过。 |
| [解释数字](./skills/principle-explain-the-number/SKILL.md) |验证|在您信任、报告或对您测量的数字采取行动之前应用：加速、回归、吞吐量、延迟或评估结果。找出限制结果的因素，并排除实际测到的工作与预期不符的可能。 |
| [控制上下文占用](./skills/principle-guard-the-context-window/SKILL.md) |协作|将批量阅读等工作交给子代理；在主线程中保留摘要，而不是原始内容。 |
| [避免因等待人工而阻塞](./skills/principle-never-block-on-the-human/SKILL.md) |协作|继续进行，呈现结果，让人类事后纠正方向；为不可逆转的行为保留确认。 |
| [将经验固化到结构中](./skills/principle-encode-lessons-in-structure/SKILL.md) |元|将规则编码为 lint、元数据标志、运行时检查或脚本，而不是更多文本。 |

</details>

<a id="not-shipped-here"></a>
## 未随仓库提供的工具

`poteto-mode` 引用了以下工具，但未将其包含在仓库中：

- `/deslop` 和 `cursor-team-kit` 插件中的 `deslop` 技能均由该插件提供。
- `control-cli`（用于 CLI 和 TUI）和 `control-ui`（用于浏览器、Electron、Web）也以 `cursor-team-kit` 形式提供。
- `/create-skill` 是 cursor 内置的。 cursor 还附带一个内置 `/autopilot`，用于监视 pr。在 `poteto-mode` 中，pr-status 请求改为转到 [babysit 操作手册](./skills/poteto-mode/playbooks/babysit.md)。

如果您想要全套，请安装 `cursor-team-kit` 和 pstack。

<a id="why-are-there-no-planning-skills"></a>
## 为什么没有规划能力？

cursor 已经有一个很棒的计划模式，与 pstack 配合得很好。但就我个人而言，我不相信计划。最好的规范是代码。如果您确实想制定计划，[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 涵盖了它，但这不是默认的。

<a id="make-it-yours"></a>
## 按需定制

`poteto-mode` 是我的风格。你可能不想要这样。

输入[`/automate-me`](./skills/automate-me/SKILL.md)。它会挖掘您最近的会话记录，根据您的实际工作方式起草 `<your-name>-mode` 技能，并通过下面的 pstack 进行路由。您以 pstack 为基础，最终与 `poteto-mode` 一起获得您自己的路由技能。

模型也是可配置的。输入[`/setup-pstack`](./skills/setup-pstack/SKILL.md)。它会检测您有权访问的模型，并编写一个始终应用的小规则，将每个角色（代码、判断、评审小组）映射到模型。每项技能都会读取该规则；如果规则不存在，就回退到合理默认值，因此您只覆盖您想要的内容。

当默认值更改时，更改之前编写的规则仍会继续使用旧默认值，直到您再次运行 `/setup-pstack`。该运行会替换它识别的旧默认值，并保留其模型与默认值不同的任何其他角色。要删除它无法识别的固定配置，请先删除该角色的行或文件。

<a id="automations"></a>
## 自动化

pstack 还提供了一个休眠的 [benny 自动化包](./automations/benny/)。 benny 对 Slack 问题报告进行分类，然后使用真实的 UI 证据复现并修复已确认的错误。它的文件没有注册为斜杠技能。

要进行设置，请将 cursor 指向 [`FOR_AGENTS.md`](./automations/benny/FOR_AGENTS.md)。安装程序将包复制到位于 `.cursor/automations/benny/` 的目标存储库中，启用 pstack 以共享技能，并将用户配置保留在复制的包之外。 benny 在 cursor 自动化上运行，因此它仅适用于 cursor。

<a id="license"></a>
## 许可证

MIT
