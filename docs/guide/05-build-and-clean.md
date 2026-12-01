<a id="build-the-change-and-clean-the-diff"></a>
# 构建更改并清理差异

构建操作手册共享一门学科。说出你观察到的情况，并让操作手册要求证据。此页面显示了每个常见构建任务的提示中应输入的内容，以及保持差异可审查的清理习惯。

<a id="prompt-each-build-playbook-with-what-you-know"></a>
## 用您所知道的内容提示每个构建操作手册

错误提示会说明症状并要求首先重现：

```text
/poteto-mode 该命令在重试后发出两条记录。首先重现，然后修复并验证。
```

功能提示会说明行为以及不得更改的内容：

```text
/poteto-mode 添加 --json 标志。文本输出保持字节相同。验证两种形式。
```

在结构移动之前，重构提示会固定行为：

```text
/poteto-mode 将解析移至一个模块，零行为变化。先记录当前的输出，然后证明它没有变化。
```

性能提示说明的是测量结果，而不是印象：

```text
/poteto-mode 在此灯具上启动需要 1.8 秒。跟踪它，修复测量的原因，告诉我之前和之后。
```

这些路径中的每一个都指向其操作手册（[Bug修复](../../skills/poteto-mode/playbooks/bug-fix.md)、[功能](../../skills/poteto-mode/playbooks/feature.md)、[重构](../../skills/poteto-mode/playbooks/refactoring.md)、[性能问题](../../skills/poteto-mode/playbooks/perf-issue.md))，并且操作手册提供了您未键入的步骤：修复之前重现、实现之前命名数据形状、重组之前固定行为、配置文件优化之前。

想要持续提升一个数字，有[爬山操作手册](../../skills/poteto-mode/playbooks/hillclimb.md)。给它度量、目标和尝试下限，它就会在冻结的测量运行环境中一次循环一个假设。它保留胜利并恢复其他一切。

两个性能操作手册都在其编号上运行 [`/benchmark-checklist`](../../skills/benchmark-checklist/SKILL.md)。 Perf issues 会审查其基线及其后的每个数字，而 Hillclimb 在冻结之前会审查其运行环境。 [验证并交付](./06-verify-and-ship.md#vet-a-measured-number-with-benchmark-checklist) 显示何时自行键入。

有时您在进行任何修复之前都需要先找到原因。对于实时症状，例如泄漏、空闲的 CPU 旋转或视觉故障，[运行时取证操作手册](../../skills/poteto-mode/playbooks/runtime-forensics.md) 会检测运行过程。对于您已经捕获的配置文件，[跟踪取证操作手册](../../skills/poteto-mode/playbooks/trace-forensics.md) 会读取产物并将热帧映射到源。两者都返回诊断结果，而不是修复结果：

```text
/poteto-mode here's a cpuprofile from the slow startup.告诉我时间都去哪儿了以及哪些源代码行拥有它。还没有修复。
```

<a id="write-the-failing-test-first-with-tdd"></a>
## 首先使用 `/tdd` 编写失败的测试

当一个bug有一个便宜的本地测试路径时，整个提示可以是两个词：

```text
/tdd 执行器
```

从上下文来看，这就足够了。 [`/tdd`](../../skills/tdd/SKILL.md) 编写因预期原因而失败的最小测试，然后进行修复，然后重新运行测试。如果测试需要广泛的运行环境设置或脆弱的模拟，则该技能会如此说明并使用最接近的可执行检查。当真实的命令是更有力的证据时，不要强行进行测试。

<a id="load-the-typescript-rules-by-name"></a>
## 按名称加载 TypeScript 规则

[`typescript-best-practices`](../../skills/typescript-best-practices/SKILL.md) 将类型系统原则转化为具体规则：可区分联合、边界处的 `unknown`、详尽的变体、模式派生类型。它不会自行加载，因此当任务涉及 `.ts` 或 `.tsx` 文件时，请键入 `/typescript-best-practices`。

<a id="clean-before-you-commit"></a>
## 提交前清洁

[打开 PR 操作手册](../../skills/poteto-mode/playbooks/opening-a-pr.md) 在每次提交之前在 diff 上运行 `/deslop`，并且 poteto-mode 将 [`/unslop`](../../skills/unslop/SKILL.md) 应用于 PR 描述和提交正文。 `/deslop` 在 `cursor-team-kit` 插件中提供，而不是在 pstack 中提供。如果您没有，请用简单的语言要求相同的结果：删除叙述性注释、不受支持的防护、无效的兼容性路径和不相关的编辑。

对于文字表达，`/unslop` 采用目标和任何额外的规则：

```text
/unslop 自述文件更改，无破折号
```

您将开发自己的速记法。该技能可以从 `unslop that, tighten it` 等简洁提示中很好地读取意图。

<a id="strip-the-comments-with-no-comments"></a>
## 用 `/no-comments` 去掉注释

评论需要他们自己的通行证，而不是来自撰写评论的代理人。作者捍卫自己的评论就像你捍卫自己的评论一样。因此，在审查之前，请将它们交给新的眼睛：

```text
/no-comments 差异
```

[`/no-comments`](../../skills/no-comments/SKILL.md) 生成 [Comment Sicko](../../agents/comment-sicko.md)，一个带有简短保留列表的只读审阅者：许可证头、公共 API 上的文档注释、解释代码不能做什么的链接、由无法重塑的外部依赖项强制的行为。其他一切都会过去。您自己的代码中的惊喜不会得到这样的通过。该注释作为重构标志返回，并且 `/no-comments` 修复了它在根本原因上接受的标志。当评论声明约束“请勿删除”时，该技能会将该声明编码为类型、测试或 lint。不管怎样，评论出来了。

分工值得保持清晰。 `/deslop` 清除代码中的多余内容，`/unslop` 清除文字表达中的内容，`/no-comments` 将注释交给未撰写注释的审阅者。

**陷阱：** 清理不是可选的抛光。带有叙述性评论和防御性自重的差异对于审阅者来说是未完成的，而额外的代码是下一个错误隐藏的地方。如果差异感觉被填充，请在提交之前说 `deslop it`，而不是在审核后说出来。

下一步：[验证并交付](./06-verify-and-ship.md)。
