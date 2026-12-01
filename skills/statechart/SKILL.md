---
name: statechart
description: "检查 TLA+ 模型与 TLC 或 Lean 4 校样，并将其绘制为 Mermaid。报告 TLA+ 的最短错误路径，以及 Lean 的简单英语引理图、证明树、间隙、失败步骤、本机代码和自定义公理 4. 用于 /statechart。"
disable-model-invocation: true
---

<a id="statechart"></a>
# 状态图

用操作员的话说，画出 TLA+ 系统如何在状态之间移动或 Lean 4 证明如何工作。

<a id="run"></a>
## 运行

`scripts/statechart` 在 Node 22.18 至 22.x、Node 23.6 或更高版本、Bun 1.1.5 或更高版本或者 Deno 2.0 或更高版本上运行 `scripts/statechart.ts`。在本机 Windows 上，使用 Node 22.18 至 22.x、或 Node 23.6 或更高版本运行 `node --disable-warning=ExperimentalWarning <skill dir>/scripts/statechart.ts`。第一个位置参数选择 TLA+ 或 Lean 4 模式。 `--out DIR` 在两种模式下都必须是新的或空的。

<a id="tla-models"></a>
### TLA+型号

在存储库外部的临时文件夹中工作，编写 TLA+ 规范及其配置，然后运行：

```sh
<skill dir>/scripts/statechart SPEC.tla [--config FILE] [--view FILE] [--out DIR]
```

第一个 TLA+ 运行使用 mise 安装 TLC 和 Java，并且需要网络访问。 `--tactics` 仅适用于 `.lean` 文件，并在 `.tla` 输入上退出 2。

<a id="lean-4-proofs"></a>
### Lean 4张样张

针对固定到 Lean `v4.34.1` 的 `.lean` 文件或没有 `lean-toolchain` 的独立 `.lean` 文件运行：

```sh
<skill dir>/scripts/statechart FILE.lean THEOREM [--view FILE] [--tactics] [--out DIR]
```

- `THEOREM` 采用完整的声明名称或 `FILE.lean` 中唯一的点式后缀。不安全声明和非定理定义退出 2。
- 将 `--out` 指向存储库外部的临时文件夹，这样图表就不会出现在您的结账中。如果没有 `--out`，输出将转到 `FILE.lean` 旁边的 `<short-theorem>-proof`。
- `--view FILE` 将简单英语视图模块应用于 `lemmas.mmd` 和 `proof.mmd`。
- `--tactics` 显示 `proof.mmd` 盒子内的原始 Lean 战术线。
- `--config` 仅适用于 TLA+ 规格，并在 `.lean` 输入上退出 2。
- 工具链查找从包根检查 `LEAN_SYSROOT`，然后检查 `PATH` 上的 `lean` 和 `lake`，然后为 `v4.34.1` 安装固定的 `mise` `http:lean`。每个已解析的二进制文件都必须报告 `v4.34.1`。任何其他引脚或版本均退出 2。
- 在调用 `lake setup-file` 的 Lake 包上运行。 `lake setup-file` 写入 gitignored `.lake/` 文件夹，并且当包没有时可能会创建 `lake-manifest.json`。首先将 Lake 包复制到临时文件夹中，这样 `.lake/` 就不会出现在您的结帐中。

<a id="tla-workflow"></a>
## TLA+工作流程

<a id="write-the-spec"></a>
### 编写规格

- 将操作员同意的每条规则写为 `INVARIANT`。规则可以检查屏幕、结果、存储的值或消息。添加规则所需的任何变量，切勿削弱规则以使其成立。
- 将 `Next` 写为操作的析取，例如 `YouPressPlay \/ YouPressStop`。否则，TLC 将每个步骤命名为 `Next`。
- 没有步出的状态会破坏 `NoDeadlock`，即使它是有效的结束状态。如果`INVARIANT`或`PROPERTY`已使用`NoDeadlock`，则规则名称为`CHECK_DEADLOCK`。在`Next`中添加一个无操作结束状态动作，例如`Done == phase \in {"paid", "failed"} /\ UNCHANGED vars`，并在`step()`中标记它。

<a id="pick-the-tla-chart"></a>
### 选择 TLA+ 图表

将操作员的状态标签、箭头标签、阶段、颜色和标题放入 `--view FILE` 模块中。其`state(vars)`导出选取图表形状：

- 字符串绘制平面图：`export const state = (v) => (v.paid ? "Paid" : "Paying");`
- 数组绘制父状态：`export const state = (v) => v.main.split(".");`
- 对象为每个键绘制一个并行区域：`export const state = (v) => ({ Playback: v.playback, Volume: v.volume });`

标签说明操作员看到或关心的内容，例如“付款”或“租赁持有，写入待定”，没有变量名称。在 `vars` 中，TLA+ 序列是从 1 开始键入的对象，因此 `v.pc[1]` 是 `pc[1]`。集合就是一个数组。

将 `step(action, from, to)` 导出到 TLC 操作名称以及 `vars` 之前和之后的标签箭头。写下操作员看到发生的情况，例如“您按下播放”或“连接失败”，不带代码或 TLA+ 操作名称。当两个操作产生相同的图表转换时，为它们指定相同的标签，以便它们共享一个箭头。

当步骤需要条件时，将其附加在运算符单词的括号中，例如 `you press play [while the file loads]`。在区域图表中，省略其他区域的括号。该命令会自动添加其他区域条件，例如 `[when Offline]`，并且自定义括号会覆盖它们。当未标记的值决定目标状态时，在标签中命名结果，例如“名册读取失败”。

该视图还可以导出三个可选属性：

- `group(vars)` 返回阶段名称。当图表状态的模型状态属于不同组时，图表状态不会有颜色。
- `colors` 将每个组名称映射到 `blue`、`orange`、`purple`、`yellow`、`teal`、`tan` 或 `pink`。
- `title` 设置图表标题。

使 `state()`、`group()` 和 `step()` 仅依赖于它们的参数。该命令每个模型状态最多调用一次 `state()` 和 `group()`，每个步骤最多调用一次 `step()`，并对图表和 `report.md` 重复使用这些答案。

该图表省略了保留在一个状态标签内的步骤。拆分标签时操作员必须看到这样的步骤。

目标是 20 支或更少的箭。首先粗化 `state()` 标签。合并行为相似的值，并删除操作员不需要的详细信息，例如其返回不会改变任何内容的正在进行的调用。保留每个错误路径状态和每个标记。切勿将 `breaks` 状态转换为 `mayBreak` 或合并违反不同规则的状态。如果图表仍然太忙，请从 `step()` 返回 `null` 以执行不需要的步骤，例如通用重置或重复箭头。隐藏步骤时，请遵循四个规则：

- 保持每个图表状态都可以从开始状态通过箭头到达。
- 在可以进入模型的每个图表状态中至少保留一个向外箭头。
- 将所有步骤隐藏在箭头后面，或者不隐藏任何步骤，这样就不会缩小其条件。
- 列出交接中隐藏的步骤。

<a id="read-the-tla-report"></a>
### 阅读 TLA+ 报告

- 当一个状态背后的每个模型状态都违反规则时，它会得到 `breaks`，而当只有一些模型状态违反规则时，它会得到 `mayBreak`。图例列出了每个标记被破坏的规则，并将多个规则合并到一个标记上，因此在交接中说明哪个状态破坏了哪个规则。在区域图表中，当包含该州的每个区域州组合都可以违反规则时，该州就会获得标记。当一个组合可以违反规则并且它的所有状态都没有标记时，该组合中的每个状态都会获得一个标记。
- TLC 探索过去的损坏状态，因此该图表包括 bug 后状态，并且无界模型可以永远运行。保持常数较小或添加 `CONSTRAINT`。
- 对于 `VIEW` 或 `SYMMETRY`，TLC 将等效状态折叠为一个代表。箭头可以指向该代表，而不是步骤所达到的状态，并且 `report.md` 会在出现时进行注释。
- TLC 检查经过 `CONSTRAINT` 或 `ACTION_CONSTRAINT` 的状态的规则，但不探索它们或检查它们是否存在死锁。仅当最短 bug 路径在此结束时，图表才会绘制过去绑定状态，并且 `report.md` 给出该路径。 TLC 还在 `ACTION_CONSTRAINT` 排除的步骤之后检查规则，即使另一条路径到达下一个状态也是如此。仅当最短 bug 路径以其结尾时，图表才会绘制排除的步骤。
- 该命令在写入的配置上运行 TLC，并由一名工作人员运行。当规则被破坏时，它会删除该规则并重新运行 TLC，直到没有规则被破坏。第一次中断后重新运行，停在 100,000 个不同的状态。如果重新运行达到该上限或因错误而停止，`report.md` 会在“未检查的规则”下列出跳过的规则，并且图表会将它们保留为未标记。这些规则可能有效，也可能被打破。从配置中删除损坏的规则或缩小模型以检查它们。由于 cap 模块更改了 TLC 的变量顺序，因此 `PROPERTY` 重新运行可以返回不同的反例。
- `tlc.out` 在配置上保存 TLC 的输出。当图表省略损坏规则的错误路径时，`tlc-RULE.out` 保存找到它的运行的输出。当 Java 使用 `-XX:+UseParallelGC` 运行并且 TLC 重复其第一个警告时，`tlc.out` 会记录该警告一次，因为 TLC 忽略了 `-tool` 输出中的重复项。

<a id="lean-4-workflow"></a>
## Lean 4 工作流程

一次运行详细说明 `FILE.lean` 一次，并将最多四个文件写入 `--out`：

- `lemmas.mmd` 绘制定理依赖性 `flowchart TD`，上限为 60 个节点。每个引理以其文档字符串摘要开头，夹在单词或子句边界上，位于其短名称上方，并且图例注释为 `Arrows mean uses`。 Solid Edge 仅交叉编译器辅助工具。虚线 `via def` 边缘跨越用户定义、不透明或感应。粗边缘追踪未经证实的最短路径。
- 当定理有策略步骤时，`proof.mmd` 绘制证明树 `flowchart TD`，上限为 40 个区块。框省略类型和活页夹前导码，并从嵌套拆分中删除重复的父前缀，例如 `mp.`。他们翻译标准 Lean 外壳标签 `mp`、`mpr`、`inl`、`inr`、`zero`、`succ`、`nil`、`cons`、 `true` 和 `false` 为简单英语。如果没有 `--tactics`，方框将省略原始策略脚本并显示声明、新的局部假设、调用的引理和结果：`Proven`、`Unproven gap (sorry)`、`Failing step`、`Open goal` 或 `Depends on unproven gap`。
- `report.md` 列出了审计结论、最短的未经证明的路径、完整的公理列表、未截断的假设、目标和每个块的策略脚本、引理语句以及目标定理范围内的 Lean 诊断。
- `facts.json` 存储 `scripts/lean/Extract.lean` 中的 `format: 1` JSON。

<a id="write-a-lean-4-view"></a>
### 写一个Lean 4视图

将简单的英文标题、权利要求摘要、组名称和分支描述放入 `--view FILE` 模块中：

- `title` 是一个字符串或 `{ lemmas?: string, proof?: string }`。
- `lemma(info)` 返回纯英语字符串 `{ label, group?, hide? }`、`null` 以隐藏干净的支持引理或 `undefined`。
- `group(info)` 返回纯英文子图标题以替换原始模块名称 `null` 或 `undefined`。
- `branch(info)` 返回纯英文字符串或 `{ label, detail? }` 作为证明树节点。 `info` 携带稳定的 `id` 值，例如 `"root"` 和 `"root.0"`，以及 `goal`、`newHyps`、`tactics`、`lemmas`、`status`、 `caseTag`、`rawCaseTag`、`depth`、`isRoot`、`isLeaf` 和 `times`。当`times > 1`折叠不同目标的分支时，`info.goal`是`""`，`info.newHyps`为空。
- `caseLabel(tag, info)` 返回分割分支的纯英文边缘标签，或 `undefined`。

编译器强制执行三个健全性规则：

- 视图永远不能隐藏目标定理、任何具有 `sorry` 的节点或失败的步骤、任何自定义公理、任何本机计算节点或任何依赖于未经证明的间隙或公理的引理。如果视图试图隐藏一个视图，该命令将退出 2。
- 视图永远无法更改信任类别或将未经验证的分支变为绿色。身份等级、红色或琥珀色形状、粗边缘和信任徽章始终来自 Lean 事实。
- 当视图隐藏干净的支持引理时，编译器会桥接传递依赖边，保留所有公理，以便 `checkAxioms` 仍然与 `Lean.collectAxioms` 一致，并在图表图例和 `report.md` 中记录隐藏计数。

<a id="exit-codes-and-trust-boundary"></a>
### 退出代码和信任边界

- Exit `0` 表示最多使用 `propext`、`Classical.choice` 和 `Quot.sound` 的封闭证明。
- 退出 `1` 表示审核结果：`sorry`、目标定理中的失败步骤、开放目标、未经检查的本机代码（例如 `native_decide` 或 `Lean.ofReduceBool`）或自定义公理。
- Exit `2` 意味着无效参数、错误的 `--view` 导出或健全性违规、不支持的 Lean 引脚、`module` 头文件、缺失或不明确的定理，或者 `checkAxioms` 或 `checkTree` 不变故障。
- Exit `130` 或 `143` 表示 `SIGINT` 或 `SIGTERM` 停止运行，杀死工作进程组，并且不写入任何内容。

策略提取详细说明了包代码，因此 Lean 图表解释了证明，并且不会取代独立的构建或公理验证门。

<a id="show-the-chart"></a>
## 显示图表

首先显示 TLA+ 的 `chart.mmd` 或 `lemmas.mmd`，然后将 `proof.mmd` 作为 Lean 4 的可选向下钻取，作为 `mermaid` 代码块。

对于 TLA+，图表预算是由 TLC 在写入的配置上计数的 500 个状态。超过 500 个状态时，该命令仅绘制 bug 路径，并且在没有违反规则时不写入 `chart.mmd`。它仍然检查每条规则，`report.md` 给出状态计数和每个错误路径。缩小模型以绘制整个图形。

当操作员要求图像或图表太大而无法作为文本阅读时，根据 `references/render.md` 使用 Pele 渲染图表。除非操作员要求，否则不要使用其他渲染器。

<a id="hand-off"></a>
## 交接

向操作员提供每个图表、其 Mermaid 文本以及将文件重新生成到新 `--out` 文件夹中的命令。

- 对于 TLA+，为每个 bug 添加一行规则、该规则的操作员语句以及来自 `report.md` 的编号路径。说明模型遗漏的内容以及 `--view` 隐藏的任何步骤。
- 对于 Lean 4，以简单英语引理图 `lemmas.mmd` 开头，并包含 `proof.mmd` 作为可选的深入分析。列出每个未经验证的路径和 `report.md` 的退出判决，并记下 `--view` 隐藏的任何支持引理。

当 TLA+ 模型描述代码时，针对真实代码重放每个错误路径作为测试或实时复现，每个操作一个步骤。如果没有出现错误，则将模型视为错误，直到证明并非如此。

## 中文文档与测试基准

测试样例目录中的 `report.md` 是中文阅读版，`report.expected.txt` 保留检查器原始输出，供回归测试逐字比较。更新测试基准时，需同步维护中文阅读版。
