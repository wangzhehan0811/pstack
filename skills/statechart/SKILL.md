---
name: statechart
description: "使用 TLC 检查 TLA+ 模型，或检查 Lean 4 证明，并绘制为 Mermaid 图。报告 TLA+ 的最短缺陷路径；对于 Lean 4，提供通俗英语引理依赖图、证明树，以及未证明的缺口、失败步骤、原生代码和自定义公理。用于 /statechart。"
disable-model-invocation: true
---

<a id="statechart"></a>
# 状态图

用使用者自己的语言，画出 TLA+ 系统如何在状态间迁移，或 Lean 4 证明如何成立。

<a id="run"></a>
## 运行

`scripts/statechart` 在 Node 22.18 至 22.x、Node 23.6 或更高版本、Bun 1.1.5 或更高版本或者 Deno 2.0 或更高版本上运行 `scripts/statechart.ts`。在本机 Windows 上，使用 Node 22.18 至 22.x、或 Node 23.6 或更高版本运行 `node --disable-warning=ExperimentalWarning <skill dir>/scripts/statechart.ts`。第一个位置参数选择 TLA+ 或 Lean 4 模式。 `--out DIR` 在两种模式下都必须指向新目录或空目录。

<a id="tla-models"></a>
### TLA+ 模型

在存储库外部的临时文件夹中工作，编写 TLA+ 规范及其配置，然后运行：

```sh
<skill dir>/scripts/statechart SPEC.tla [--config FILE] [--view FILE] [--out DIR]
```

首次运行 TLA+ 模式使用 mise 安装 TLC 和 Java，并且需要网络访问。 `--tactics` 仅适用于 `.lean` 文件，对于 `.tla` 输入会以退出码 2 结束。

<a id="lean-4-proofs"></a>
### Lean 4 证明

针对固定到 Lean `v4.34.1` 的 `.lean` 文件或没有 `lean-toolchain` 的独立 `.lean` 文件运行：

```sh
<skill dir>/scripts/statechart FILE.lean THEOREM [--view FILE] [--tactics] [--out DIR]
```

- `THEOREM` 采用完整的声明名称或 `FILE.lean` 中唯一的点式后缀。不安全声明与非定理定义均会导致退出码 2。
- 将 `--out` 指向存储库外部的临时文件夹，这样图表就不会写入工作副本。如果没有 `--out`，输出将转到 `FILE.lean` 旁边的 `<short-theorem>-proof`。
- `--view FILE` 将通俗英语视图模块应用于 `lemmas.mmd` 和 `proof.mmd`。
- `--tactics` 显示 `proof.mmd` 盒子内的原始 Lean tactic（证明策略）语句。
- `--config` 仅适用于 TLA+ 规范，对于 `.lean` 输入会以退出码 2 结束。
- 工具链查找以包根目录为起点：先检查 `LEAN_SYSROOT`，再检查 `PATH` 中的 `lean` 和 `lake`，最后使用固定为 `v4.34.1` 的 `mise` `http:lean` 安装。每个已解析的二进制文件都必须报告 `v4.34.1`。任何其他固定版本或实际版本均会导致退出码 2。
- 在 Lake 包中运行时，会直接在包目录中调用 `lake setup-file`。 `lake setup-file` 写入被 Git 忽略的 `.lake/` 文件夹，并可能在包缺少 `lake-manifest.json` 时创建该文件。首先将 Lake 包复制到临时文件夹中，这样 `.lake/` 就不会写入工作副本。

<a id="tla-workflow"></a>
## TLA+ 工作流程

<a id="write-the-spec"></a>
### 编写规范

- 将使用者同意的每条规则写为 `INVARIANT`。规则可以检查屏幕、结果、存储的值或消息。添加规则所需的任何变量，切勿削弱规则以使其成立。
- 将 `Next` 写为操作的析取，例如 `YouPressPlay \/ YouPressStop`。否则，TLC 将每个步骤命名为 `Next`。
- 没有出边动作的状态会违反 `NoDeadlock`，即使它是有效的结束状态。如果`INVARIANT`或`PROPERTY`已使用`NoDeadlock`，则规则名称为`CHECK_DEADLOCK`。在`Next`中添加一个保持状态不变的结束状态动作，例如`Done == phase \in {"paid", "failed"} /\ UNCHANGED vars`，并在`step()`中标记它。

<a id="pick-the-tla-chart"></a>
### 选择 TLA+ 图表

将使用者的状态标签、箭头标签、阶段、颜色和标题放入 `--view FILE` 模块中。其`state(vars)`导出选取图表形状：

- 字符串绘制平面图：`export const state = (v) => (v.paid ? "Paid" : "Paying");`
- 数组绘制父状态：`export const state = (v) => v.main.split(".");`
- 对象为每个键绘制一个并行区域：`export const state = (v) => ({ Playback: v.playback, Volume: v.volume });`

用使用者看到或关心的内容作为状态标签，例如“付款中”或“已持有租约，等待写入”，不要使用变量名。在 `vars` 中，TLA+ 序列是以从 1 开始的索引为键的对象，因此 `v.pc[1]` 是 `pc[1]`。集合就是一个数组。

导出 `step(action, from, to)`，根据 TLC 动作名及动作前后的 `vars` 为箭头添加标签。写下使用者看到发生的情况，例如“您按下播放”或“连接失败”，不带代码或 TLA+ 操作名称。当两个操作产生相同的图表转换时，为它们指定相同的标签，以便它们共享一个箭头。

当步骤需要条件时，用使用者的语言，将条件放在方括号中附加到标签末尾，例如 `you press play [while the file loads]`。在区域图表中，省略其他区域的括号。该命令会自动添加其他区域条件，例如 `[when Offline]`，并且自定义括号会覆盖它们。当未标记的值决定目标状态时，在标签中命名结果，例如“名册读取失败”。

该视图还可以导出三个可选属性：

- `group(vars)` 返回阶段名称。当图表状态的模型状态属于不同组时，图表状态不会有颜色。
- `colors` 将每个组名称映射到 `blue`、`orange`、`purple`、`yellow`、`teal`、`tan` 或 `pink`。
- `title` 设置图表标题。

使 `state()`、`group()` 和 `step()` 仅依赖于它们的参数。该命令每个模型状态最多调用一次 `state()` 和 `group()`，每个步骤最多调用一次 `step()`，并对图表和 `report.md` 重复使用这些答案。

图表会省略未超出同一状态标签的步骤。如果使用者必须看到这类步骤，就应拆分状态标签。

尽量将箭头数量控制在 20 条以内。先降低 `state()` 标签的细分程度。合并行为相似的值，并删除使用者不需要的详细信息，例如其返回不会改变任何内容的正在进行的调用。保留每个缺陷路径状态和每个标记。切勿将 `breaks` 状态转换为 `mayBreak` 或合并违反不同规则的状态。如果图表仍然过于拥挤，对无需显示的步骤从 `step()` 返回 `null`，例如通用重置或重复箭头。隐藏步骤时，请遵循四个规则：

- 保持每个图表状态都可以从开始状态通过箭头到达。
- 对于模型中仍可执行下一步的每个图表状态，至少保留一条出边。
- 同一箭头代表的步骤要么全部隐藏，要么全部保留，避免缩窄该箭头所代表的条件。
- 列出交接中隐藏的步骤。

<a id="read-the-tla-report"></a>
### 阅读 TLA+ 报告

- 当一个图表状态代表的所有模型状态都违反某条规则时，它会得到 `breaks`，而当只有一些模型状态违反规则时，它会得到 `mayBreak`。图例列出了每种标记对应的被违反规则，并将多个规则合并到一个标记上，因此在交接中说明哪个状态违反了哪条规则。在区域图表中，当包含某个状态的所有区域状态组合都可能违反规则时，该状态就会获得标记。当一个组合可以违反规则并且它的所有状态都没有标记时，该组合中的每个状态都会获得一个标记。
- TLC 在遇到违规状态后仍继续探索，因此该图表包括缺陷发生后的状态，并且无界模型可以永远运行。保持常数较小或添加 `CONSTRAINT`。
- 对于 `VIEW` 或 `SYMMETRY`，TLC 将等效状态折叠为一个代表。箭头可以指向该代表，而不是步骤所达到的状态，并且 `report.md` 会在出现时进行注释。
- TLC 会对越过 `CONSTRAINT` 或 `ACTION_CONSTRAINT` 约束边界的状态检查规则，但不探索它们或检查它们是否存在死锁。仅当最短缺陷路径在此结束时，图表才会绘制越过约束边界的状态，并且 `report.md` 给出该路径。 TLC 还在 `ACTION_CONSTRAINT` 排除的步骤之后检查规则，即使另一条路径到达下一个状态也是如此。仅当最短缺陷路径以其结尾时，图表才会绘制排除的步骤。
- 该命令按原样提供的配置运行 TLC，且只使用一个工作进程。当某条规则被违反时，它会移除该规则并重新运行 TLC，直到没有规则被违反。首次发现违规后的重跑在探索到 100,000 个不同状态时停止。如果重新运行达到该上限或因错误而停止，`report.md` 会在“未检查的规则”下列出跳过的规则，并且图表会将它们保留为未标记。这些规则可能成立，也可能被违反。从配置中移除已知被违反的规则或缩小模型以检查它们。由于状态数量上限模块更改了 TLC 的变量顺序，因此 `PROPERTY` 重新运行可以返回不同的反例。
- `tlc.out` 保存 TLC 按原样提供的配置运行时的输出。当图表省略被违反规则对应的缺陷路径时，`tlc-RULE.out` 保存找到它的运行的输出。当 Java 使用 `-XX:+UseParallelGC` 运行并且 TLC 重复其第一个警告时，`tlc.out` 会记录该警告一次，因为 TLC 忽略了 `-tool` 输出中的重复项。

<a id="lean-4-workflow"></a>
## Lean 4 工作流程

每次运行仅对 `FILE.lean` 执行一次 elaboration（将表层语法转换并检查为核心表达式），并将最多四个文件写入 `--out`：

- `lemmas.mmd` 绘制定理依赖性 `flowchart TD`，上限为 60 个节点。每个引理在短名称上方展示文档字符串摘要，并在单词或分句边界处截断；图例注明 `Arrows mean uses`。实线边仅跨过编译器生成的辅助声明。带有 `via def` 的虚线边跨过用户定义、不透明定义或归纳类型。粗线边标出通向未证明内容的最短路径。
- 当定理包含 tactic 步骤时，`proof.mmd` 绘制证明树 `flowchart TD`，上限为 40 个区块。方框省略类型与绑定变量的前置说明，并从嵌套拆分中删除重复的父前缀，例如 `mp.`。它们将标准 Lean 分支标签 `mp`、`mpr`、`inl`、`inr`、`zero`、`succ`、`nil`、`cons`、 `true` 和 `false` 翻译成通俗英语。如果没有 `--tactics`，方框将省略原始 tactic 脚本并显示待证命题、新增局部假设、调用的引理和结果：`Proven`、`Unproven gap (sorry)`、`Failing step`、`Open goal` 或 `Depends on unproven gap`。
- `report.md` 列出了审计结论、通向未证明内容的最短路径、完整的公理列表、各方框未经截断的假设、目标和 tactic 脚本、引理语句以及目标定理范围内的 Lean 诊断。
- `facts.json` 存储 `scripts/lean/Extract.lean` 中的 `format: 1` JSON。

<a id="write-a-lean-4-view"></a>
### 编写 Lean 4 视图

将通俗英语标题、待证命题摘要、组名称和分支描述放入 `--view FILE` 模块中：

- `title` 是一个字符串或 `{ lemmas?: string, proof?: string }`。
- `lemma(info)` 返回通俗英语字符串、`{ label, group?, hide? }`、用于隐藏无信任风险的辅助引理的 `null`，或 `undefined`。
- `group(info)` 返回用于替换原始模块名称的通俗英语子图标题、`null` 或 `undefined`。
- `branch(info)` 返回通俗英语字符串或 `{ label, detail? }` 作为证明树节点。 `info` 携带稳定的 `id` 值，例如 `"root"` 和 `"root.0"`，以及 `goal`、`newHyps`、`tactics`、`lemmas`、`status`、 `caseTag`、`rawCaseTag`、`depth`、`isRoot`、`isLeaf` 和 `times`。当`times > 1`折叠不同目标的分支时，`info.goal`是`""`，`info.newHyps`为空。
- `caseLabel(tag, info)` 返回分割分支的通俗英语边标签，或 `undefined`。

编译器强制执行三条健全性（soundness）规则：

- 视图永远不能隐藏目标定理、任何具有 `sorry` 的节点或失败的步骤、任何自定义公理、任何原生计算节点或任何依赖于未证明的缺口或公理的引理。如果视图试图隐藏上述任一项，该命令将退出 2。
- 视图永远无法更改信任类别或将未经验证的分支变为绿色。状态类、红色或琥珀色形状、粗线边和信任徽章始终来自 Lean 事实。
- 当视图隐藏无信任风险的辅助引理时，编译器会桥接传递依赖边，保留所有公理，以便 `checkAxioms` 仍然与 `Lean.collectAxioms` 一致，并在图表图例和 `report.md` 中记录隐藏计数。

<a id="exit-codes-and-trust-boundary"></a>
### 退出代码和信任边界

- 退出码 `0` 表示最多使用 `propext`、`Classical.choice` 和 `Quot.sound` 的封闭证明。
- 退出码 `1` 表示审计发现：`sorry`、目标定理中的失败步骤、未闭合目标、未经检查的原生代码（例如 `native_decide` 或 `Lean.ofReduceBool`）或自定义公理。
- 退出码 `2` 表示参数无效、错误的 `--view` 导出或违反健全性规则、不支持的 Lean 固定版本、带有 `module` 头部的文件、缺失或不明确的定理，或者 `checkAxioms` 或 `checkTree` 不变量检查失败。
- 退出码 `130` 或 `143` 表示 `SIGINT` 或 `SIGTERM` 停止运行，杀死工作进程组，并且不写入任何内容。

tactic 提取会对包中的代码执行 elaboration，因此 Lean 图表解释了证明，不能替代独立构建或公理验证门槛。

<a id="show-the-chart"></a>
## 显示图表

以 `mermaid` 代码块展示图表：TLA+ 展示 `chart.mmd`；Lean 4 先展示 `lemmas.mmd`，可再用 `proof.mmd` 展示证明细节。

对于 TLA+，图表上限为 500 个状态，以 TLC 按原样配置统计的数量为准。超过 500 个状态时，该命令仅绘制缺陷路径，并且在没有违反规则时不写入 `chart.mmd`。它仍然检查每条规则，`report.md` 给出状态数量与每条缺陷路径。缩小模型以绘制整个图形。

当使用者要求图像或图表太大而无法作为文本阅读时，根据 `references/render.md` 使用 Pele 渲染图表。除非使用者要求，否则不要使用其他渲染器。

<a id="hand-off"></a>
## 交接

向使用者提供每个图表、其 Mermaid 文本以及将文件重新生成到新 `--out` 文件夹中的命令。

- 对于 TLA+，为每个缺陷添加一行说明，包含规则、使用者对该规则的自然语言表述，以及 `report.md` 中的编号路径。说明模型遗漏的内容以及 `--view` 隐藏的任何步骤。
- 对于 Lean 4，以通俗英语引理依赖图 `lemmas.mmd` 开头，并包含 `proof.mmd` 作为可选的深入分析。列出每条通向未证明内容的路径和 `report.md` 的退出码所代表的结论，并记下 `--view` 隐藏的任何支持引理。

当 TLA+ 模型描述代码时，针对真实代码重放每个缺陷路径作为测试或实时复现，每个操作一个步骤。如果没有出现错误，则将模型视为错误，直到证明并非如此。

## 中文文档与测试基准

测试样例目录中的 `report.md` 是中文阅读版，`report.expected.txt` 保留检查器原始输出，供回归测试逐字比较。更新测试基准时，需同步维护中文阅读版。
