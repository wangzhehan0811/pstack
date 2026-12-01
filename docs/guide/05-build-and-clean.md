<a id="build-the-change-and-clean-the-diff"></a>
# 构建更改并清理差异

各类构建操作手册遵循共同的工程要求。说出你观察到的情况，并让操作手册要求证据。此页面显示了每个常见构建任务的提示中应输入的内容，以及保持差异可审查的清理习惯。

<a id="prompt-each-build-playbook-with-what-you-know"></a>
## 用您所知道的内容提示每个构建操作手册

缺陷修复提示应说明症状并要求首先复现：

```text
/poteto-mode 该命令在重试后发出两条记录。首先重现，然后修复并验证。
```

功能提示会说明行为以及不得更改的内容：

```text
/poteto-mode 添加 --json 标志。文本输出保持字节相同。验证两种形式。
```

重构提示应在调整结构前固定行为：

```text
/poteto-mode 将解析移至一个模块，零行为变化。先记录当前的输出，然后证明它没有变化。
```

性能提示说明的是测量结果，而不是印象：

```text
/poteto-mode 使用这个测试样例启动需要 1.8 秒。跟踪它，修复测量的原因，告诉我之前和之后。
```

这些路径中的每一个都指向其操作手册（[Bug修复](../../skills/poteto-mode/playbooks/bug-fix.md)、[功能](../../skills/poteto-mode/playbooks/feature.md)、[重构](../../skills/poteto-mode/playbooks/refactoring.md)、[性能问题](../../skills/poteto-mode/playbooks/perf-issue.md))，并且操作手册提供了您未键入的步骤：修复之前复现、实现之前命名数据形状、重组之前固定行为、优化之前先采集性能剖析。

想要持续提升一个数字，有[爬山操作手册](../../skills/poteto-mode/playbooks/hillclimb.md)。明确指标、目标和最低尝试次数后，它会在固定的测量环境中逐次检验假设，只保留有效改进，回退其余尝试。

这两份性能操作手册都会用以下技能核验测量结果： [`/benchmark-checklist`](../../skills/benchmark-checklist/SKILL.md)。 性能问题排查会核验基线和后续每个数字，迭代优化则会在固定测量环境前核验该环境。 [验证并交付](./06-verify-and-ship.md#vet-a-measured-number-with-benchmark-checklist) 显示何时自行键入。

有时您在进行任何修复之前都需要先找到原因。对于实时症状，例如泄漏、空闲时 CPU 空转或视觉故障，[运行时取证操作手册](../../skills/poteto-mode/playbooks/runtime-forensics.md) 会对运行中的进程添加观测手段。对于已经采集的性能剖析文件，[轨迹分析操作手册](../../skills/poteto-mode/playbooks/trace-forensics.md) 会读取产物并将热点栈帧映射到源码。两者都返回诊断结果，而不是修复结果：

```text
/poteto-mode 这是启动缓慢时采集的 cpuprofile。请说明时间耗在哪里，并定位到对应源码行，暂时不要修复。
```

<a id="write-the-failing-test-first-with-tdd"></a>
## 首先使用 `/tdd` 编写失败的测试

当一个bug有一个成本较低的本地测试路径时，整个提示可以是两个词：

```text
/tdd 这个问题
```

从上下文来看，这就足够了。 [`/tdd`](../../skills/tdd/SKILL.md) 编写因预期原因而失败的最小测试，然后进行修复，然后重新运行测试。如果测试需要广泛的运行环境设置或脆弱的模拟，则该技能会如此说明并使用最接近的可执行检查。当真实的命令是更有力的证据时，不要强行进行测试。

<a id="load-the-typescript-rules-by-name"></a>
## 按名称加载 TypeScript 规则

[`typescript-best-practices`](../../skills/typescript-best-practices/SKILL.md) 将类型系统原则转化为具体规则：可区分联合、边界处的 `unknown`、穷尽分支处理、从 Schema 派生类型。它不会自行加载，因此当任务涉及 `.ts` 或 `.tsx` 文件时，请键入 `/typescript-best-practices`。

<a id="clean-before-you-commit"></a>
## 提交前清洁

[打开 PR 操作手册](../../skills/poteto-mode/playbooks/opening-a-pr.md) 在每次提交之前在 diff 上运行 `/deslop`，并且 poteto-mode 将 [`/unslop`](../../skills/unslop/SKILL.md) 应用于 PR 描述和提交正文。 `/deslop` 在 `cursor-team-kit` 插件中提供，而不是在 pstack 中提供。如果您没有，请用简单的语言要求相同的结果：删除叙述性注释、缺乏依据的防御性检查、无效的兼容性路径和不相关的编辑。

对于文字表达，`/unslop` 采用目标和任何额外的规则：

```text
/unslop 自述文件更改，无破折号
```

您将开发自己的速记法。该技能可以从 `unslop that, tighten it` 等简洁提示中很好地读取意图。

<a id="strip-the-comments-with-no-comments"></a>
## 用 `/no-comments` 去掉注释

代码注释需要单独审查，而且应由未编写这些注释的代理来审查。作者会像你维护自己写的内容一样维护自己的注释。因此，在审查之前，请交给另一位审阅者：

```text
/no-comments 差异
```

[`/no-comments`](../../skills/no-comments/SKILL.md) 生成 [Comment Sicko](../../agents/comment-sicko.md)，一个带有简短保留列表的只读审阅者：许可证头、公共 API 上的文档注释、解释代码本身无法说明之处的链接、由无法重塑的外部依赖项强制的行为。其余注释原则上应移除。自己代码中的意外行为不属于这些保留例外。这类注释会被列为需要重构的问题；`/no-comments` 会从根因上处理它接受的问题。当注释声称存在约束“请勿删除”时，该技能会提出将约束编码为类型、测试或 lint 的方案。最终应移除这类注释。

分工值得保持清晰。 `/deslop` 清除代码中的多余内容，`/unslop` 清除文字表达中的内容，`/no-comments` 将注释交给未撰写注释的审阅者。

**陷阱：** 清理不是可选的抛光。带有复述代码的注释和多余的防御性代码的差异对于审阅者来说是未完成的，而额外的代码是下一个错误隐藏的地方。如果差异感觉被填充，请在提交之前说 `deslop it`，而不是在审核后说出来。

下一步：[验证并交付](./06-verify-and-ship.md)。
