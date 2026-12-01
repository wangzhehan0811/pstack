<a id="steer-with-principle-names"></a>
# 使用原则名称进行转向

pstack 将 24 条原则作为个人技能提供。 `/poteto-mode` 在每个多步骤任务开始时读取其索引，应用任务触发的索引，并在其回复中命名每个应用的原则及其更改的决策。

你不援引原则。你用他们的名字来引导。每个名称都指向代理已经阅读的完整规则，因此一个短语比一段说明更准确地重定向工作。

<a id="steering-in-practice"></a>
## 实践中的转向

假设代理即将将一个新适配器固定到三个现有适配器上：

```text
在添加之前先使用减法。首先删除过时的适配器，然后设计剩下的适配器。
```

假设它声称成功是因为构建通过了：

```text
应用证明它有效。运行真实的导入流程并显示书面记录。
```

假设两个并行尝试即将写入同一个分支：

```text
在序列化共享状态之前分开。为每次尝试提供自己的工作树，没有锁。
```

每个短语之所以落地，是因为它背后的规则是特定的。代理人仍然必须在答复中说明规则改变了哪个决定。没有决定的原则引用意味着代理人指定了规则但没有应用它。

<a id="the-24-briefly"></a>
## 24、简单来说

核心原则决定构建多少以及何时重新考虑设计：

- [懒惰协议](../../skills/principle-laziness-protocol/SKILL.md) 更喜欢删除和解决问题的最小更改。
- [基础思考](../../skills/principle-foundational-thinking/SKILL.md) 在编写逻辑之前选择核心数据结构。
- [根据第一原则重新设计](../../skills/principle-redesign-from-first-principles/SKILL.md) 集成了新的要求，就好像它从第一天起就存在一样。
- [攻击前提](../../skills/principle-attack-the-premise/SKILL.md) 写下两个或多个失败修复共享的前提，并在下一次修复之前直接对其进行测试。
- [先减后加](../../skills/principle-subtract-before-you-add/SKILL.md) 在其上构建之前先消除自重。
- [最小化读者负担](../../skills/principle-minimize-reader-load/SKILL.md) 折叠读者必须记住的层和隐藏状态。
- [面向结果的执行](../../skills/principle-outcome-oriented-execution/SKILL.md) 将重写收敛到目标设计，而不是保留一次性兼容性状态。
- [体验优先](../../skills/principle-experience-first/SKILL.md) 选择用户的结果而不是实施的便利性。
- [耗尽设计空间](../../skills/principle-exhaust-the-design-space/SKILL.md) 在没有先例的情况下构建两个或三个竞争原型。
- [构建杠杆](../../skills/principle-build-the-lever/SKILL.md) 构建执行或证明工作的脚本，以便审阅者可以重新运行它。当代理不断手工做同样的事情时，让它编写它希望拥有的工具或技能。如果脚本每次都能以相同的方式执行某个步骤，请使用该脚本，并为判断调用保存代理。

架构原则决定状态、验证和兼容性所在的位置：

- [对域进行建模](../../skills/principle-model-the-domain/SKILL.md) 在一种结构中编码重复的规则，而不是分散的条件。
- [边界规则](../../skills/principle-boundary-discipline/SKILL.md) 在边界进行验证并信任内部类型。
- [类型系统纪律](../../skills/principle-type-system-discipline/SKILL.md) 使非法状态无法表示。
- [使操作幂等](../../skills/principle-make-operations-idempotent/SKILL.md) 将重试收敛到相同的最终状态。
- [迁移调用者然后删除旧版 API](../../skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md) 迁移和删除一波完成。
- [序列化共享状态之前分离](../../skills/principle-separate-before-serializing-shared-state/SKILL.md) 在添加协调之前删除共享。

验证原则定义了什么才算是证据：

- [证明它有效](../../skills/principle-prove-it-works/SKILL.md) 验证真实产物，而不是代理。
- [修复根本原因](../../skills/principle-fix-root-causes/SKILL.md) 在更改代码之前重现并追踪原因。
- [按顺序工作到可验证单元](../../skills/principle-sequence-verifiable-units/SKILL.md) 在开始下一个之前以检查方式结束每个小单元。
- [测试行为，而非实现](../../skills/principle-test-behavior-not-implementation/SKILL.md) 断言代码用户可以观察到的内容，因此当该行为中断并在内部更改后仍然存在时，测试就会失败。
- [解释数字](../../skills/principle-explain-the-number/SKILL.md) 列出了限制测量数字的因素，并在任何人信任或报告之前排除它测量了其他内容。 [`/benchmark-checklist`](../../skills/benchmark-checklist/SKILL.md) 将其转化为您在实际运行中回答的七个问题。

授权原则使并行工作保持理智：

- [保护上下文窗口](../../skills/principle-guard-the-context-window/SKILL.md) 将批量阅读路由到子代理并将结果保留在主聊天中。
- [避免因等待人工而阻塞](../../skills/principle-never-block-on-the-human/SKILL.md) 继续进行可逆工作并展示结果。

还有一个元原则：

- [编码结构中的课程](../../skills/principle-encode-lessons-in-structure/SKILL.md) 将您重复两次的建议转化为 lint、检查或脚本。 [`/correct`](../../skills/correct/SKILL.md) 将其应用于整个存储库，如 [Make it yours](./09-make-it-yours.md#fix-the-environment-with-correct) 中所示。

不要记住清单。现在浏览一下，然后当你发现特工正在做一些这里的名字会阻止的事情时再回来。词汇就是这样固定下来的。

下一页：[让它成为你的](./09-make-it-yours.md)。
