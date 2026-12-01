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
  <b>镜像</b> 由 Poteto 创建的 cursor/plugins/pstack，作为独立镜像保持同步。由 Plannotator 赞助。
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

许多技能是 Cursor 特定的。它们已被重写，可以在任何运行环境中工作。

Codex 忽略 `disable-model-invocation: true` 标记，该标记使大多数 pstack 技能无法运行，除非您调用它们。因此，每个标记的技能也会得到一个 `agents/openai.yaml`，它告诉 Codex 相同的事情。该技能不在 Codex 的启动提示中，并且 `$skill` 仍然运行它。 ([#26](https://github.com/backnotprop/pstack/issues/26))

此镜像还保留了两项尚未合入上游的社区修复：

- `no-comments` 在无法核实外部规则（依赖、平台或协议）时，会保留相关注释并标记待审，而不是删除；评审被拒绝也不再中止整个流程。([#14](https://github.com/backnotprop/pstack/issues/14))
- `watch-pr` 不再将来自分叉的拉取请求添加到监视的堆栈中，因此来自分叉仓库的评审评论不会进入代理的上下文，并且它会在打印之前从审阅路径、作者和评论文本中删除控制字符。来自 [cursor/plugins#1194](https://github.com/cursor/plugins/pull/1194) 的补丁。 ([cursor/插件#1193](https://github.com/cursor/plugins/issues/1193))
<!-- mirror:end -->

---

<a id="pstack"></a>
# pstack

[参见Pstack博客](https://x.com/poteto/article/2094457600259842065?lang=en)

我是[poteto](https://x.com/poteto)。我不是总裁或首席执行官，但我在 Meta、Netflix 和 Cursor 处理过数百万行代码。我也是 React 核心团队的一员，帮助构建和维护 React 编译器。

人们越来越认为人工智能编写了太多的垃圾代码。我同意。我不想像一个由 20 名 slop 艺术家组成的团队那样进行交付。没有质量的产量不是我所渴望的目标。要想走得快，就先走深。

**pstack 是我的答案。** 这些与我每天在 Cursor 上发布高质量代码所使用的技能相同。这使得 cursor 成为一个真正的工程团队。我们的目标不是最大化 loc，事实上恰恰相反。 pstack 帮助您编写更少但质量更高的代码。

**pstack 为您提供无所畏惧的并行性。** 当您可以深入研究一个代理并相信它能够编写良好的、可验证的代码时，您就可以真正充满信心地进行并行化。使用 `poteto-mode` 启动多个代理，并相信他们会在工作中应用严格的工程原理。

**cursor 为您提供世界上最好的产品。** 每个前沿型号都有其优点和缺点。使用带有 pstack 的任何型号。事实上，我的许多技能都使用多模型工作流程来利用每个模型的独特优势。

分叉它。改进它。让它成为你的。欢迎 PR！

<a id="install-1"></a>
## 安装

```bash
/add-plugin pstack
```

在 claude code 中：

```bash
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

claude code 为第三方市场关闭自动更新，因此 pstack 保留在您安装的版本上。要打开它，请运行 `/plugin`，打开 **marketplaces** 选项卡，选择 `cursor-plugins`，然后选择 **启用自动更新**。要手动更新一次，请运行 `claude plugin update pstack@cursor-plugins`。

claude code 是插件命令和代理的前缀，因此 `/poteto-mode` 是 `/pstack:poteto-mode`。 [claude code 适配器](./docs/harness/claude-code.md) 映射所有其他 cursor 名称。在 claude code 中，`/pstack:setup-pstack` 将您的模型选择写入 `~/.claude/rules/pstack-models.md`，并且需要仅使用 cursor 功能的步骤（例如 bugbot 或自动化）将通过一行注释跳过。

claude code 从存储库根目录的 [`harness/pstack/`](https://github.com/cursor/plugins/tree/main/harness/pstack) 安装生成的 pstack 副本，包括本自述文件和指南。更改 pstack 后，从存储库根运行 `node scripts/generate-pstack-harness-trees.mjs` 并提交结果。当生成的副本已过期时，ci 会失败。

<a id="get-started"></a>
## 开始使用

两步：

1. 运行 [`/setup-pstack`](./skills/setup-pstack/SKILL.md)，选择推理预算，然后选择您想要的模型。
2. 每当你做任何需要严谨的事情时，请使用[`/poteto-mode`](./skills/poteto-mode/SKILL.md)。

新来的？ [pstack 指南](./docs/guide/README.md) 将引导您完成第一个实际任务，从设置和提示到验证和夜间运行。卡住了，或者不确定哪个技能适合？询问[`/poteto-help`](./skills/poteto-help/SKILL.md)。

就是这样。其他技能是根据情况而定的，模式技能会根据需要为您使用它们。开箱即用的代码委托（功能、重构、错误修复、性能、爬山）、文字表达和判断将在 xhigh 处运行到 opus 5.5，并且没有角色运行在 xhigh 之上。在审查小组之外，fable 5.2 仅在您命名时或在两次 opus 5.5 运行同一简短失败后运行。默认面板为 fable 5.2 / opus 5.5 / gemini 4 neon。 [`/setup-pstack`](./skills/setup-pstack/SKILL.md) 更改其中任何一个。

<a id="usage"></a>
## 用法

在任务开始时使用 [`/poteto-mode`](./skills/poteto-mode/SKILL.md)。它会读取您的请求，从一组操作手册中进行选择，并根据步骤需要运行其他技能。

在键入任务之前，从 `/` 菜单中选择 `/poteto-mode`，以便 cursor 将技能附加到消息中。

<a id="just-use-poteto-mode"></a>
### 只需使用[`/poteto-mode`](./skills/poteto-mode/SKILL.md)

这个技能是主要的捷径。每当我需要代理进行严格的工程工作时我都会使用它。它附带二十二个操作手册：

```
/poteto-mode 这个公关有一个微妙的错误，即使在空闲时，滚动也会每 750 毫秒漂移一次。重现
首先，然后修复并验证。
```

```
/poteto-mode 我要去睡觉了。即使 ci 剥落，堆栈也会着陆。我希望一切都合并
早上。
```

<details>
<summary>第二十二条操作手册</summary>

| 操作手册 |对于 |
|---|---|
| [调查](./skills/poteto-mode/playbooks/investigation.md) |只读问题。 x 是如何工作的，为什么 y 是这样构建的，我们确定吗？ |
| [错误修复](./skills/poteto-mode/playbooks/bug-fix.md) |重现缺陷，找出根本原因，并使用运行时证据进行修复。 |
| [性能](./skills/poteto-mode/playbooks/perf-issue.md) |追踪测得的缓慢程度并根据基线进行改进。 |
| [爬山](./skills/poteto-mode/playbooks/hillclimb.md) |针对目标的一项指标的持续、科学的改进，通过前后测量循环假设以及每次接受的胜利一次提交。 |
| [运行时取证](./skills/poteto-mode/playbooks/runtime-forensics.md) |通过仪器诊断实时症状（泄漏、空闲 CPU 旋转、故障）。 |
| [痕迹取证](./skills/poteto-mode/playbooks/trace-forensics.md) |诊断捕获的分析产物（cpuprofile、trace、spindump、堆快照）。 |
| [专题](./skills/poteto-mode/playbooks/feature.md) |从命名数据形状构建的新的或更改的行为。 |
| [重构](./skills/poteto-mode/playbooks/refactoring.md) |结构或形状的行为保留变化。 |
| [原型](./skills/poteto-mode/playbooks/prototype.md) |一个一次性的草图，可以廉价地做出设计或行为决策，或者通过观察来解决经验分叉。 |
| [视觉奇偶校验](./skills/poteto-mode/playbooks/visual-parity.md) |两种实现之间的像素精确 ui 等效性。 |
| [创作技巧](./skills/poteto-mode/playbooks/authoring-a-skill.md) |编写或编辑 SKILL.md。 |
| [评估](./skills/poteto-mode/playbooks/eval.md) |测试技能或提示变化如何影响座席行为，盲法。 |
| [PR 跟进](./skills/poteto-mode/playbooks/babysit.md) |驱动 pr 或堆栈准备合并：冲突、审查线程、ci。 |
| [交付](./skills/poteto-mode/playbooks/shipping.md) |独立验证绿色堆栈，然后默认通过 github 或可用的Origin自下而上地合并连续验证的运行。 |
| [自主运行](./skills/poteto-mode/playbooks/autonomous-run.md) |不间断地完成一项漫长的任务。 |
| [自动驾驶仪-完整](./skills/poteto-mode/playbooks/autopilot-full.md) |运行独立的 PR 并与每个 PR 的一个所有者合并。集群会验证每个代码就绪头，并且以后对补丁的每次更改都会得到新的检查。 |
| [自动驾驶仪堆栈](./skills/poteto-mode/playbooks/autopilot-stack.md) |完全自动驾驶，无需合并。构建并验证 PRS 供操作员审查和合并，仅将 PR 堆叠在其所构建的 PR 上。 |
| [会话代答](./skills/poteto-mode/playbooks/session-pickup.md) |恢复或接管前任代理人的进行中工作。 |
| [安全暂停](./skills/poteto-mode/playbooks/pause-safely.md) |彻底暂停进行中的工作，以便稍后恢复。 |
| [多阶段计划](./skills/poteto-mode/playbooks/multi-phase-plan.md) |跨阶段或堆叠 PR 的工作。 |
| [工作树清理](./skills/poteto-mode/playbooks/worktree-cleanup.md) |通过修剪合并或废弃的工作树和陈旧的 ios 模拟器来回收磁盘，安全门控。 |
| [打开公关](./skills/poteto-mode/playbooks/opening-a-pr.md) |使用传统的提交标题和简报式正文，从小型有序提交中打开准备好的公关。在所有其他操作手册的末尾引用。 |

</details>



当调用它时：

1. 将您的任务与[操作手册](./skills/poteto-mode/playbooks/)匹配，并打开一个待办事项列表，其第一项是其步骤，逐字复制。
2. 在各步骤触发时调用相应技能。
3. 为消费者和维护者编写不间断的回复。

完整的规则和操作手册位于[`skills/poteto-mode/SKILL.md`](./skills/poteto-mode/SKILL.md)。

要保持 [`/poteto-mode`](./skills/poteto-mode/SKILL.md) 跨回合打开，请从 `/` 菜单中选择它，然后按 option+enter (mac) 或 alt+enter (windows) 而不是 Enter。这使其成为[自定义模式](https://cursor.com/docs/skills#using-a-skill-as-a-custom-mode)，cursor 在代理窗口和 cli 中提供该模式。它每回合都会保留在上下文中，直到您退出该模式。纯输入仅将其附加到一封邮件。

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 与 cursor 的 `/loop` 命令配合得非常好。您可以让 cursor 工作数小时而不牺牲严谨性。

<a id="skills-1"></a>
## 技能

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 在步骤需要时为您运行其中的大部分（`why`、`architect`、`arena`、`swarm`、`interrogate`、`unslop`、 `no-comments`、`technical-writing`、`tdd` 及原理）。下表适用于您直接想要一个的情况：

```
/how 我们如何取消运行中的任务？逐个查找待取消任务时，是否会产生 n+1 查询？
```

```
/interrogate 评论此项目。
```

<details>
<summary>所有技能</summary>

| 技能 | 使用场景 |
|---|---|
| [`/poteto-mode`](./skills/poteto-mode/SKILL.md) |任何重要任务的默认入口点。 |
| [`/poteto-help`](./skills/poteto-help/SKILL.md) |您是 pstack 的新手，或者不确定哪种技能、操作手册或原则适合。找出您想要做什么，回答该部分，然后提示您输入。仅当您键入 `/poteto-help` 时运行。 |
| [`/in-your-own-words`](./skills/in-your-own-words/SKILL.md) |您希望代理在问题开始之前回放您的目标和问题。仅当您键入 `/in-your-own-words` 时运行。 |
| [`/sharpen`](./skills/sharpen/SKILL.md) |在发送之前，您希望得到更深入而不是更大的提示：顶级专业人士会做什么您没有要求的事情，他们会从哪里开始，他们的方法和工具，以及外部检查结果是否正确。交回重写的提示，该提示要求代理对实验可以解决的任何选择进行原型设计，并将产品和偏好选择留给您。不执行任务。仅当您键入 `/sharpen` 时运行。 |
| [`/reframe`](./skills/reframe/SKILL.md) |你无法说出你正在构建的东西的名称，因此你无法向代理商明确询问。从您的文件和您自己的话开始。如果他们可以描述多个问题，它会列出可能的两到三个问题，并用符号区分每个问题，并选择最有可能的问题。然后它会给出 8 到 12 个专家术语，按照它们对您构建的内容的改变程度进行排名，每个术语都与它命名的描述部分以及它检查的链接的真实项目相关联。借用 2 或 3 个相邻领域的术语，这些术语以其他名称解决了相同的问题，说明每个类比在哪里出现问题，然后用新单词重写您的描述。仅当您键入 `/reframe` 时运行。 |
| [`/how`](./skills/how/SKILL.md) |您想要了解子系统如何工作。 |
| [`/why`](./skills/why/SKILL.md) |你想知道为什么要这样建造一些东西。来自记录的答案，而不是代码：引入它的提交和公关讨论以及后来的每次更改，以及当该线索很薄弱时的其他来源。引用作者所写的内容，标记自己的推论，并说出记录没有回答的内容。 |
| [`/recall`](./skills/recall/SKILL.md) |您正在开始或恢复工作，并希望根据您自己的聊天历史记录和共享记录重建某个主题的最近上下文，并作为一份紧凑的当前状态摘要传回。 |
| [`/ketchup`](./skills/ketchup/SKILL.md) |你想知道自上次消息以来此聊天中发生了什么变化，用简单的文字和小视觉效果，列出等待你的每一个项目，并且可以仅从回复中确定，即使这会使回复很长。 |
| [`/ketchup-video`](./skills/ketchup-video/SKILL.md) |您希望将 `/ketchup` 重播作为带字幕的幻灯片短视频，并在其下方以文本形式等待您的来电。 |
| [`/blast-radius`](./skills/blast-radius/SKILL.md) |您有一个看起来很小的更改，并且想知道它还会破坏什么，但事实是它是安全的，因为它是通过运行代码证明的，而不是断言的。 |
| [`/architect`](./skills/architect/SKILL.md) |您将要编写跨越函数边界的代码，并希望首先确定调用者的用法、类型和模块形状。 |
| [`/arena`](./skills/arena/SKILL.md) |你想要对同一件事进行 N 次并行尝试，然后抓住每件事中最好的部分。 |
| [`/swarm`](./skills/swarm/SKILL.md) |您需要 N 个跨不同部门或种族的并行工作人员，然后是一份汇总报告。 |
| [`/interrogate`](./skills/interrogate/SKILL.md) |你有一个差异，并希望不同的模型尝试打破它，只保留运行证明的结果。 |
| [`/automate-me`](./skills/automate-me/SKILL.md) |您想要自己的 `-mode` 技能，该技能是根据您的实际工作方式起草的。 |
| [`/make-bot-ui`](./skills/make-bot-ui/SKILL.md) |您想要一个页面或仪表板，其按钮可以通过 Webhook 唤醒 Grok 机器人，包括发送者密钥切换和 Tailscale。 |
| [`/setup-pstack`](./skills/setup-pstack/SKILL.md) |您想要选择每个角色使用哪些模型 pstack。检测您的模型并编写配置规则。 |
| [`/reflect`](./skills/reflect/SKILL.md) |完成了一项漫长的任务，您希望将配方捕获为技能编辑。 |
| [`/correct`](./skills/correct/SKILL.md) |你不断地纠正代理人的同样错误。挖掘错误类别的历史记录，在有效的最高级别修复每个错误类别（架构，然后是类型、lint 和 ci，然后是测试，最后是文档），并保留一个表，将每个规则与强制规则配对。 |
| [`/teach`](./skills/teach/SKILL.md) |您想要真正了解变更或子系统，而不仅仅是对其进行总结。运行如何+为什么并编织一个简单的解释，一个图表一个图表地构建。 |
| [`/tdd`](./skills/tdd/SKILL.md) |你正在修复一个错误，并且有一个便宜的本地测试路径。首先编写失败的测试，然后编写修复。 |
| [`/benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) |您运行了基准测试或测量了加速或回归。在报告或采取行动之前审查数字（限制器、调整、错误、重复运行、端到端相关性）。 |
| [`/no-comments`](./skills/no-comments/SKILL.md) |审查前删除评论；产生评论 Sicko，修复已接受的发现，为声明的约束提供编码。 |
| [`/typescript-best-practices`](./skills/typescript-best-practices/SKILL.md) |您正在阅读或编辑打字稿。在语法中奠定了类型系统规则原则。 |
| [`/figure-it-out`](./skills/figure-it-out/SKILL.md) |不适合捆绑操作手册。为该任务设计严格的、可审计的操作手册。 |
| [`/show-me-your-work`](./skills/show-me-your-work/SKILL.md) |你想要一个可审查的决策轨迹。将决策记录到您可以提交的 tsv。 |
| [`/create-verification-skill`](./skills/create-verification-skill/SKILL.md) |您的项目没有脚本化的方式来证明应用程序的行为。针对任何语言或平台，使用特征图生成项目本地验证技能。 |
| [`/maintain-verification-skill`](./skills/maintain-verification-skill/SKILL.md) |您验证技能的功能图已偏离应用程序。源波 + 一次实时传递，最多 1 个 PR 已验证的修正。 |
| [`/create-formal-verification-skill`](./skills/create-formal-verification-skill/SKILL.md) |测试无法达到破坏竞争、重试、状态机、解析器或不安全代码的情况。使用适合并生成项目本地技能的工具验证一个属性，以便在每次更改时重新检查它。 |
| [`/maintain-formal-verification-skill`](./skills/maintain-formal-verification-skill/SKILL.md) |您的正式验证涵盖的代码自上次检查以来已发生更改。更新模型、运行环境或属性以匹配代码，重新运行，并说明每次失败是验证中的漂移还是代码中的错误。 |
| [`/statechart`](./skills/statechart/SKILL.md) |拥有该行为的人需要查看它，而不是阅读规范。检查 tla+ 模型，绘制用户所看到的Mermaid状态图，标记每个违反规则的状态，并给出每个状态的最短路径。 |
| [`/unslop`](./skills/unslop/SKILL.md) |你正在清理写作。删除 AI 告诉。 |
| [`/bro`](./skills/bro/SKILL.md) |你希望用简单的人类语言重述最后一条信息，而不是行话。 |
| [`/technical-writing`](./skills/technical-writing/SKILL.md) |文档、RFC、自述文件、PR 描述、提交消息的分层文档标准（Diátaxis + Google 开发人员风格 + STE + 全球英语）。 |

</details>



<a id="examples"></a>
### 例子

大多数情况下，我在任务开始时输入 [`/poteto-mode`](./skills/poteto-mode/SKILL.md) 并让它路由到操作手册。其他技能会根据步骤需要而触发。有一些是我直接伸手去拿的。


<details>
<summary>全部示例</summary>

```
错误修复：/poteto-mode 这个公关有一个微妙的错误，滚动甚至每 750 毫秒就会漂移一次
                   闲置时。首先重现，然后修复并验证。
perf: /poteto-mode 即使我们进行虚拟化，加载一个大列表也需要一两秒的时间。
                   运行 cpu 跟踪并告诉我原因。
功能：/poteto-mode 在功能标志后面构建一个小功能。验证它是否真的有效。
原型：/poteto-mode 构建了两个 Markdown 渲染器原型，以便我们进行比较。
                   为每个生成一个代理。
多相：/poteto-mode 将这些技能开源为插件。无内部泄漏，工作正常
                   在临时目录中，首先显示依赖关系图。
通宵跑步：/poteto-mode 我要去睡觉了。即使 ci 剥落，堆栈也会着陆。我想要
                   到了早晨，一切都融合在一起了。
保姆：/poteto-mode 检查 pr 123。有什么未完成的吗？
视觉奇偶校验：/poteto-mode 当此标志打开时，行间距太高。第二张图片
                   是正确的。重现并修复直到匹配。
弄清楚：/poteto-mode 我要离开。从同步存储中迁移每个调用者
                   到新的异步，保持行为相同。我想相信它已经完成了
                   就在我回来的时候。
如何：/how 我们要取消运行吗？当我们查找每一次要取消的运行时，我们是否有n+1？
为什么：/why 这个功能标志还没有打开吗？
架构师：将此仪器设计为高信号且无误报。 /architect
                   这第一。
竞技场：/arena 按照我的提示逐字前往竞技场。我想比较他们的建议
                   和你的。
swarm：/swarm 根据 check.sh 检查 packages/ 下的每个包。每人一名工人
                   包。一份报告。
询问：/interrogate 审查此项目。
tdd：/tdd 实施
unslop：我们可以unslop并收紧新的变化吗？
反映：/reflect 时间太长了。捕捉我们学到的东西，这样下次运行就不会
                   重复一遍。
正确：/correct
向我展示你的工作：/show-me-your-work 保留决策轨迹，我回来后可以查看。
自动化-我：/automate-me
help: /poteto-help 我应该使用哪种技能来审查这个分支？
```

</details>

<a id="the-poteto-agent-and-comment-sicko-subagents"></a>
## `poteto-agent` 和 Comment Sicko 子代理

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 在接收它的聊天中运行。该聊天拥有操作手册、待办事项列表和每个子代理生成。

pstack 还提供 [`subagent_type: "poteto-agent"`](./agents/poteto-agent.md) 作为运行期间生成的委托的包装器。在进行任何工作之前，它会完整读取 `poteto-mode`，包括其内联原则索引。替换 `generalPurpose` 会跳过该读取和漂移。不要生成 `poteto-agent` 来运行操作手册本身。

[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 和 [`subagent_type: "poteto-agent"`](./agents/poteto-agent.md) 通过同一包装器进行路由。

pstack 还附带 [Comment Sicko](./agents/comment-sicko.md)，这是一个只读评论审阅器，可用作 `subagent_type: "comment-sicko"`。通常通过 [`/no-comments`](./skills/no-comments/SKILL.md) 调用它，而不是直接调用它。

<a id="principles"></a>
## 原则

二十四短技，各一原理。 `poteto-mode` 内联索引它们并在任务启动时读取该索引。独立文件在那里，因此其他技能可以通过名称引用原则，因此索引可以指向每个规则的完整规则。

<details>
<summary>全部二十四条原则</summary>

|原则|组 |规则|
|---|---|---|
| [惰性协议](./skills/principle-laziness-protocol/SKILL.md) |核心|偏向于删除和解决问题的最小改变。 |
| [基础思考](./skills/principle-foundational-thinking/SKILL.md) |核心|在编写逻辑之前应用：选择核心类型和数据结构，对脚手架与功能工作进行排序，询问并发参与者共享什么。获得正确的数据结构，以便下游代码变得显而易见。 |
| [从第一原则重新设计](./skills/principle-redesign-from-first-principles/SKILL.md) |核心|重新设计，就好像需求从第一天起就是一个基本假设，而不是把它固定下来。 |
| [攻击前提](./skills/principle-attack-the-premise/SKILL.md) |核心|当共享一个前提的两个或多个修复程序未能通过同一门时适用。写下前提并直接测试它，然后再编写另一个假设它的修复程序。 |
| [先减后加](./skills/principle-subtract-before-you-add/SKILL.md) |核心|首先删除自重、冗余验证器和存根引用，然后在更简单的基础上进行构建。 |
| [最小化读者负载](./skills/principle-minimize-reader-load/SKILL.md) |核心|计算问题和答案之间的层次，以及读者头脑中的隐藏状态；折叠单调用者包装器并缩小可变范围。 |
| [以结果为导向的执行](./skills/principle-outcome-oriented-execution/SKILL.md) |核心|在具有明确阶段边界的计划重写和迁移期间应用。收敛于目标架构；不要使用一次性兼容性代码来保留平滑的中间状态。 |
| [经验优先](./skills/principle-experience-first/SKILL.md) |核心|选择用户满意度而不是实施便利性；交付较少的精美功能而不是较粗糙的功能。 |
| [耗尽设计空间](./skills/principle-exhaust-the-design-space/SKILL.md) |核心|构建 2-3 个竞争原型并在提交之前并排比较。 |
| [构建杠杆](./skills/principle-build-the-lever/SKILL.md) |核心|适用于任何重要的工作，而不仅仅是批量工作：编辑、迁移、分析、检查。构建执行此操作或证明此操作的工具（codemod、脚本、生成器或您的子代理遵循的技能），而不是手动工作。该工具是审阅者可以重新运行的产物。 |
| [模型域](./skills/principle-model-the-domain/SKILL.md) |架构 |将域编码为结构而不是分散的条件。 |
| [边界纪律](./skills/principle-boundary-discipline/SKILL.md) |架构 |将警卫集中在系统边界（CLI、配置、网络、外部 API）；信任内部类型并将业务逻辑保留在纯函数中。 |
| [类型-系统-学科](./skills/principle-type-system-discipline/SKILL.md) |架构 |使非法状态无法表示，为基础类型增加语义标记，在边界处解析外部数据，耗尽变体，从权威 Schema中派生。 |
| [make-操作-幂等](./skills/principle-make-operations-idempotent/SKILL.md) |架构 |无论部分先前的运行如何，都会收敛到相同的最终状态。 |
| [迁移调用者，然后删​​除旧版 API](./skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md) |架构 |迁移调用者并删除同一轮 中的旧 API，而不是保留兼容性层。 |
| [序列化共享状态之前的单独](./skills/principle-separate-before-serializing-shared-state/SKILL.md) |架构 |先消除共享；仅当一个共享写入器是真正的不变量时才进行结构序列化。 |
| [证明它有效](./skills/principle-prove-it-works/SKILL.md) |验证|完成任务后、宣布完成之前申请。根据真实产物进行验证（运行功能、读取实际值、检查差异），而不是代理、自我报告或“它编译”。 |
| [修复根本原因](./skills/principle-fix-root-causes/SKILL.md) |验证|将每个症状追溯到系统出错的第一个地方并在那里修复。仅当守卫处理的状态合法时，它才是修复。 |
| [序列可验证单元](./skills/principle-sequence-verifiable-units/SKILL.md) |验证|适用于多步骤工作（扫描、迁移、类似编辑的运行）以及如何堆叠提交和 PR。将工作分解为小单元，每个单元都以可验证的状态结束，在下一个之前检查每个单元，并订购交付，以便顺序向审阅者证明自己。 |
| [测试行为未实现](./skills/principle-test-behavior-not-implementation/SKILL.md) |验证|当您编写、更改或保留测试时应用。断言代码的用户可以观察到什么，因此当该行为中断时测试会失败，而当仅内部发生变化时测试会保持通过。 |
| [解释数字](./skills/principle-explain-the-number/SKILL.md) |验证|在您信任、报告或对您测量的数字采取行动之前应用：加速、回归、吞吐量、延迟或评估结果。找出限制它的因素，并排除它衡量的不是你认为的工作的其他因素。 |
| [保护上下文窗口](./skills/principle-guard-the-context-window/SKILL.md) |协作|将批量路由至子代理；在主线程中保留摘要，而不是原始有效负载。 |
| [避免因等待人工而阻塞](./skills/principle-never-block-on-the-human/SKILL.md) |协作|继续进行，呈现结果，让人类事后纠正方向；为不可逆转的行为保留确认。 |
| [在结构中编码课程](./skills/principle-encode-lessons-in-structure/SKILL.md) |元|将规则编码为 lint、元数据标志、运行时检查或脚本，而不是更多文本。 |

</details>

<a id="not-shipped-here"></a>
## 未随仓库提供的工具

`poteto-mode` 引用了一些但未捆绑的内容：

- `/deslop` 和 `cursor-team-kit` 插件中的 `deslop` 技能船。
- `control-cli`（用于 CLI 和 TUI）和 `control-ui`（用于浏览器、Electron、Web）也以 `cursor-team-kit` 形式提供。
- `/create-skill` 是 cursor 内置的。 cursor 还附带一个内置 `/autopilot`，用于监视 pr。在 `poteto-mode` 中，pr-status 请求改为转到 [babysit 操作手册](./skills/poteto-mode/playbooks/babysit.md)。

如果您想要全套，请安装 `cursor-team-kit` 和 pstack。

<a id="why-are-there-no-planning-skills"></a>
## 为什么没有规划能力？

cursor 已经有一个很棒的计划模式，与 pstack 配合得很好。但就我个人而言，我不相信计划。最好的规范是代码。如果您确实想制定计划，[`/poteto-mode`](./skills/poteto-mode/SKILL.md) 涵盖了它，但这不是默认的。

<a id="make-it-yours"></a>
## 按需定制

`poteto-mode` 是我的风格。你可能不想要这样。

输入[`/automate-me`](./skills/automate-me/SKILL.md)。它会挖掘您最近的成绩单，根据您的实际工作方式起草 `<your-name>-mode` 技能，并通过下面的 pstack 进行路由。您以 pstack 为基础，最终与 `poteto-mode` 一起获得您自己的路由技能。

模型也是可配置的。输入[`/setup-pstack`](./skills/setup-pstack/SKILL.md)。它会检测您有权访问的模型，并编写一个始终应用的小规则，将每个角色（代码、判断、评审小组）映射到模型。当规则不存在时，每个技能都会读取它并回退到合理的默认值，因此您只覆盖您想要的内容。

当默认值更改时，更改之前编写的规则仍会固定旧的默认值，直到您再次运行 `/setup-pstack`。该运行会替换它识别的旧默认值，并保留其模型与默认值不同的任何其他角色。要删除它无法识别的引脚，请先删除该角色的行或文件。

<a id="automations"></a>
## 自动化

pstack 还提供了一个休眠的 [benny 自动化包](./automations/benny/)。 benny 对 slack 问题报告进行分类，然后使用真实的 UI 证据重现并修复已确认的错误。它的文件没有注册为斜线技能。

要进行设置，请将 cursor 指向 [`FOR_AGENTS.md`](./automations/benny/FOR_AGENTS.md)。安装程序将包复制到位于 `.cursor/automations/benny/` 的目标存储库中，启用 pstack 以共享技能，并将用户配置保留在复制的包之外。 benny 在 cursor 自动化上运行，因此它仅适用于 cursor。

<a id="license"></a>
## 许可证

MIT
