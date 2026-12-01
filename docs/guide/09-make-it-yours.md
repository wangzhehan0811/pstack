<a id="make-it-yours"></a>
# 让它成为你的

poteto-mode是一个人的风格。其底层操作手册、路由与模型角色同样可以适配你的风格。本页介绍了生成个人模式、从会话中获取经验教训、修复存储库以便代理不再重复错误、编写重点技能以及在您信任技能更改之前对其进行测试。

开始比你想象的要小。第一天你不需要很多技能，甚至不需要整个插件。明确提示，观察代理失败的地方，并在相同的失败出现两次时添加技能或检查。

<a id="generate-your-own-mode-with-automate-me"></a>
## 使用 `/automate-me` 生成您自己的模式

```text
/automate-me
```

你无须先描述自己的风格，因为 [`/automate-me`](../../skills/automate-me/SKILL.md) 从您的历史记录中读取它。它会挖掘您在活动工作区中最近的记录，以找出重复的偏好，包括您喜欢的回复、委托、验证、代码、文字表达和流程，然后询问您哪些模式是真正的您。它通过 Cursor 的内置 `create-skill` 流程起草 `.cursor/skills/<your-name>-mode/SKILL.md`，通过 [`/unslop`](../../skills/unslop/SKILL.md) 运行草稿，并从工作树打开 PR，以便您像任何其他更改一样查看它。

当你的习惯发生变化时再次运行它：

```text
/automate-me 自上次编辑以来更新了我的模式技能
```

更新模式仅挖掘自技能上次更改以来的历史记录。它保留未被你的后续行为否定的规则，用新证据修改规则，并仅添加新模式的部分。

<a id="capture-a-sessions-lessons-with-reflect"></a>
## 使用 `/reflect` 总结经验

在一项教会你一些东西的任务之后，立即运行：

```text
/reflect 花了太长时间。捕捉我们学到的东西，这样下次运行就不会重复它。
```

[`/reflect`](../../skills/reflect/SKILL.md) 读取记录，仅保留会改变未来代理工作的经验，并将提案分类为 `Accepted`、`Rejected` 和 `Backlog`。在任何技能更改之前，它都会等待您的批准。仅当提案会改变未来的决定时才批准该提案。单次异常会话只能算一个事例，不能直接上升为规则。

<a id="fix-the-environment-with-correct"></a>
## 使用 `/correct` 修复环境

当您一次又一次纠正代理的相同错误时，修复属于存储库，而不是您的下一个提示。按约束的有效性与持久性排列可选方案：

1. 通过架构或更好的数据结构使错误不可能发生。
2. 使用类型阻止它，或者使用 lint 或 CI 检查，且报错应明确说明修复办法。
3. 通过测试抓住它。
4. 将其写入文档或代理规则。代理跳过文字规则时，没有检查会失败，因此这种方案排在最后。

人工审核不在列表中。它要解决的，正是审阅者必须在每个 PR 中反复发现同一错误的问题。 [`/correct`](../../skills/correct/SKILL.md) 执行以下操作：

```text
/correct 代理继续直接调用数据库客户端，而不是通过存储库层
```

它读取最近的提交、回退、审查意见以及解释解决方法的评论，然后将错误分组。一旦发生两次，才将其计为重复错误类别。它针对最常见的错误类别，选择有效的最高层级逐类修复，每类一个提交，并证明每个新检查都因过去的真实错误而失败。它还在代理指令文件中保留一个表，将每条规则与其强制执行机制配对，使缺乏执行机制的规则以重复问题的形式显现。回复列出了每个类别的证据、选择的级别以及为什么更高级别不起作用。

不带任何参数运行它，它会自己从历史记录中找到类。 `/reflect` 和 `/correct` 分担工作。 `/reflect` 从一次执行中提炼经验来改进技能。 `/correct` 更改了存储库，从而防止同类错误再次出现。当修复需要建立新的架构边界时，将其与 `/architect` 配对。 [并行运行多个项目](./07-overnight.md#run-many-projects-in-parallel) 有一个提示，可以在整个存储库中执行这两项操作。

<a id="author-a-focused-skill"></a>
## 编写职责明确的技能

当您已经知道要捕获的工作流程时：

```text
/poteto-mode 在此存储库中编写用于验证数据库迁移的技能
```

编写技能与[编写或修改技能操作手册](../../skills/poteto-mode/playbooks/authoring-a-skill.md)相匹配，通过Cursor内置的`create-skill`，校验前置信息与链接，并通过打开PR操作手册发送结果。面向智能体的文字表达比人类的文字表达具有更高的标准，因为无用的句子会成为未来智能体遵循的指令。让操作手册掌握这一点，而不是徒手编写 `SKILL.md`。

两类特殊技能有各自的生成工具。必须驱动应用程序并证明行为的技能是验证技能，因此请改用 [`/create-verification-skill`](../../skills/create-verification-skill/SKILL.md) 和 [`/maintain-verification-skill`](../../skills/maintain-verification-skill/SKILL.md)。使用模型检查器、证明或其他验证器检查代码属性的技能是形式化验证技能，因此请使用 [`/create-formal-verification-skill`](../../skills/create-formal-verification-skill/SKILL.md) 和 [`/maintain-formal-verification-skill`](../../skills/maintain-formal-verification-skill/SKILL.md)。 [验证并交付](./06-verify-and-ship.md#prove-a-property-with-a-formal-verification-skill) 涵盖这两种。

<a id="write-docs-to-a-standard-with-technical-writing"></a>
## 使用 `/technical-writing` 按照标准编写文档

技能并不是你所传递的唯一文字表达。对于文档、RFC、自述文件、PR 描述和提交消息：

```text
/technical-writing 查看自述文件更改
```

[`/technical-writing`](../../skills/technical-writing/SKILL.md)采用分层标准。它的目标是让疲惫的工程师第一次阅读时就能理解的文字表达。它首先选择文档的模式（教程、操作方法、参考或解释），然后逐句工作：谁做了什么，每个句子一个想法，避免任何可能产生两种理解的句子。用它来回顾您或代理刚刚写的内容，或者在您要求文档时预先命名。

<a id="test-a-skill-change-blind"></a>
## 对技能变更进行盲测

技能编辑会影响以后的每个会话，因此请像实验一样对其进行测试。采用别人的技能也是如此。在采用技能之前，请检查它是否能让代理更好地完成您的工作。

```text
/poteto-mode 针对此技能更改运行评估手册。两种变体的任务相同，不要让候选代理知道自己正在接受评测。
```

当某项技能反复漏掉应做的工作，而你清楚它应该怎么做时，请在一项任务中更改并测试它：

```text
/poteto-mode 更新审核技能，以便标记遗漏的迁移，并评估更改。
```

预先要求评估可以使编辑保持诚实。从一个糟糕的会话中编写的修复程序往往会过度拟合那一次会话，并且多次修改后技能会逐渐偏离目标。评测会在交付前捕捉这种偏移。

[评估操作手册](../../skills/poteto-mode/playbooks/eval.md) 是围绕一种故障模式（观察者效应）构建的。知道自己正在被评估的代理会表现出不同的行为。因此，候选代理在隔离并清理后的目录中收到看起来像日常工作的任务，而没有“评估”或“候选”等词，也不知道彼此存在。一名法官根据中性标签对所有输出进行评分，并且执行链遵循情况根据每个候选项实际阅读的文件而不是其声称的内容进行评分。

在接受判决之前，请亲自阅读每个输出。如果您不同意法官的观点，请在怀疑自己的判断之前先检查评分标准是否合理。

<a id="build-a-bot-ui-with-make-bot-ui"></a>
## 使用 `/make-bot-ui` 构建机器人界面

另有一个适用于 Grok Bot 用户的场景技能。 [`/make-bot-ui`](../../skills/make-bot-ui/SKILL.md) 构建一个小页面，其按钮通过 Webhook 例程唤醒机器人。例如，您可以滑动查看队列，并让每次滑动都触发机器人对该项目执行操作。您计算机上的服务器保存 Webhook 的发送者密钥，因此该密钥永远不会到达浏览器或聊天。该技能也涵盖通过 Tailscale 提供页面访问。

**陷阱：** 不要因技能表现不佳而在当前任务中途修改它。用单独的 PR 修复技能并保持任务继续进行。与功能工作纠缠在一起的技能编辑无法审查，也无法评估。

下一篇：[常用提示与常见陷阱](./10-recipes-and-pitfalls.md)。
