<a id="branchfoldmain"></a>
# BranchFold.main

验证通过。闭合证明最多只依赖标准公理（propext）。

文件：`BranchFold.lean` · 模块：`BranchFold` · Lean：`v4.34.1`
引理：1 个中的 1 个 · 证明块：2 个中的 2 个。

<a id="axioms"></a>
## 公理
- `propext`（标准）

<a id="goals"></a>
## 证明目标
- **根**（通过、已赋值、证明）
  `c : Color`
  `⊢ score c = 1`
  证明策略：`cases c`
- **root.0[1]（红色）**（通过、已赋值、证明）
  `⊢ score Color.red = 1`
  证明策略：`simp [score]`
- **root.0[2]（绿色）**（通过、已赋值、证明）
  `⊢ score Color.green = 1`
  证明策略：`simp [score]`
- **root.0[3]（蓝色）**（通过、已赋值、证明）
  `⊢ score Color.blue = 1`
  证明策略：`simp [score]`

<a id="lemmas"></a>
## 引理
- `BranchFold.main`（定理，BranchFold：13）
  `∀ (c : BranchFold.Color), BranchFold.score c = 1`
  库：Eq.symm、eq_self、of_eq_true
