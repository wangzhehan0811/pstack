<a id="nativedecidemain"></a>
# NativeDecide.main

审计结果： 1 条未经证实的路径。

文件：`NativeDecide.lean` · 模块：`NativeDecide` · Lean：`v4.34.1`
引理：2 个中的 2 个 · 证明块：1 个中的 1 个。

<a id="doubt-paths"></a>
## 信任风险路径
1. 未经检查的本机代码（NativeDecide.main._native.native_decide.ax_1）：NativeDecide.main -> NativeDecide.main._native.native_decide.ax_1

<a id="axioms"></a>
## 公理
- `NativeDecide.main._native.native_decide.ax_1`（未经检查的本机代码）

<a id="goals"></a>
## 证明目标
- **根**（restsOn，分配，证明）
  `⊢ 2 + 2 = 4`
  证明策略：`native_decide`

<a id="lemmas"></a>
## 引理
- `NativeDecide.main`（定理，NativeDecide：3）
  `2 + 2 = 4`
  库：of_decide_eq_true
- `NativeDecide.main._native.native_decide.ax_1`（公理，NativeDecide：4）
  `decide (2 + 2 = 4) = true`
