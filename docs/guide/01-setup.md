<a id="set-up-pstack"></a>
# 设置 pstack

在此页面中，您安装插件，选择 pstack 使用的模型，然后运行您的第一个任务。设置是一个命令加上一段简短的对话。

<a id="install-the-plugin"></a>
## 安装插件

在 Cursor 聊天中，运行：

```text
/add-plugin pstack
```

Cursor 确认插件已安装。

在 Claude Code 中，运行 `/plugin marketplace add cursor/plugins`，然后运行 `/plugin install pstack@cursor-plugins`。 Claude Code 为插件命令添加前缀，因此本指南中的每个命令都带有 `pstack:` 前缀，例如 `/pstack:setup-pstack`，它将模型规则写入 `~/.claude/rules/pstack-models.md`。 [Claude Code 适配器](../harness/claude-code.md) 涵盖了其他差异。

<a id="pick-your-models"></a>
## 选择您的模型

运行：

```text
/setup-pstack
```

[`/setup-pstack`](../../skills/setup-pstack/SKILL.md) 检测您有权访问的模型，询问推理预算，向您展示每个角色（编码执行者、判断角色、审查小组），并询问您想要什么。回答问题。它会写入 `~/.cursor/rules/pstack-models.mdc`，这是每个pstack技能都会读到的小规则。

默认值与 `large` 预算相同。编码、文字表达和判断角色使用 Opus 5.5，推理级别为 `xhigh`，审查小组和集群工作人员在 `high` 上运行。没有角色运行在 `xhigh` 之上。在审查面板之外，Fable 5.2 仅在你明确为任务指定它时或在同一任务说明的两次 Opus 5.5 运行未通过检查后运行。 `medium` 将每个角色降低一级，而 `small` 将其降低两级，并且两者都花费更少的token。

只覆盖你在意的配置。规则中未配置的角色保留技能的默认值。要恢复默认值，请删除该角色的行。重新运行 `/setup-pstack` 会保留其模型与默认值不同的任何角色。当默认值更改时，更改之前写入的规则仍会继续使用旧默认值，直到您再次运行 `/setup-pstack`。该运行会替换它识别的旧默认值，告诉您替换了哪些默认值，并保留您的其他选择。要删除它无法识别的固定配置，请先删除该角色的行或文件。

您可能想知道如果使用“自动”会发生什么。将角色设置为 `inherit-parent` 或 `auto`，pstack 就会省略子代理 `model` 字段，因此子代理继承您的父聊天模型。这两个值的含义相同，而且都不是模型标识。对于面板角色，该值是一个列表，每个条目运行一个子代理，因此列表长度设置面板大小。安装程序还配置 `swarm workers`，这是每个 `/swarm` 工作人员的默认模型，除非比赛为每个竞赛方案指定模型。

<a id="accept-the-verification-offers-or-dont"></a>
## 接受或不接受验证提议

在设置结束时，`/setup-pstack` 会寻找一种方法来证明项目中的应用程序行为，无论是 `verify-*` 技能还是现有的运行环境。如果两者都未找到，它会询问一次是否使用 [`/create-verification-skill`](../../skills/create-verification-skill/SKILL.md) 生成一个。

如果说“是”，它就会写入 `.cursor/skills/verify-<app>/`，这是一项项目本地技能，可教会代理以用户的方式驱动您的应用程序。它会在移交前实际验证一次该技能。回答“不”，设置就会继续。您可以随时自行运行 `/create-verification-skill`。 [验证并交付](./06-verify-and-ship.md#create-a-project-verification-skill) 对此进行了深入介绍。

如果您是 pstack 的新手，请说“是”。可以检查自己工作的代理会继续进行，直到检查通过。无法自检的代理会把每个结果都交还给你，要求你手工检查。在本指南的所有内容中，验证技能的回报最大。

然后安装程序提供一次使用 [`/create-formal-verification-skill`](../../skills/create-formal-verification-skill/SKILL.md) 生成形式化验证技能，除非项目已经有一个。测试检查某人想要编写的案例。形式化验证技能会检查代码的一个关键属性，例如“一个作业永远不会同时运行两次”，覆盖规定范围内的所有情况。当您的代码具有并发性、重试、状态机或解析器时，请说“是”，其中错误的成本很高，并且测试很少触及会破坏该性质的情况。否则说“不”，如果情况发生变化，稍后再运行它。 [验证并交付](./06-verify-and-ship.md#prove-a-property-with-a-formal-verification-skill) 涵盖了它。

设置完成后，开始新的聊天。模型规则适用于新会话。

<a id="keep-the-cost-in-check"></a>
## 控制成本

pstack 在子代理和审查小组上花费额外的token。这就是严谨的代价。减少花费：

- 重新运行 `/setup-pstack` 并选择较小的推理预算或更便宜的模型。主聊天中的强大模型与代码角色中更便宜、更快的模型是一个很好的划分。
- 将角色设置为 `auto` 或 `inherit-parent`，以便它在聊天自己的模型上运行。
- 缩短面板列表。每个条目运行一个子代理。
- 将 `/poteto-mode` 留给需要严谨的工作。简单且显而易见的小修改不需要启用它。

<a id="run-your-first-task"></a>
## 运行你的第一个任务

选择一些真实但很小的东西，并像向同事描述它一样描述它：

```text
/poteto-mode 在此命令中添加 --json 标志。文本输出保持字节相同。验证两者。
```

观察待办列表：前几项直接复制自匹配的操作手册；本例会匹配功能开发操作手册。

从这里您可以输入正常的后续内容。要在整个聊天过程中保持 `/poteto-mode` 处于打开状态，请使用 Option+Enter (Mac) 或 Alt+Enter (Windows)（而不是 Enter）从 `/` 菜单中选择它。这使得它成为[自定义模式](https://cursor.com/docs/skills#using-a-skill-as-a-custom-mode)，每回合都会保持在上下文中，直到您退出它。自定义模式可在代理窗口和 CLI 中使用。普通 Enter 会将技能附加到一条消息中，并随着聊天的进行而消失。

下一步：[通过 `/poteto-mode` 路由工作](./02-poteto-mode.md)。
