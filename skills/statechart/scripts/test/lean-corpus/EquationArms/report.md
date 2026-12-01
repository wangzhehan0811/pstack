<a id="equationarmsmain"></a>
# EquationArms.main

验证通过。闭合证明最多只依赖标准公理（Quot.sound，propext）。

文件：`EquationArms.lean` · 模块：`EquationArms` · Lean：`v4.34.1`
引理：1 个中的 1 个 · 证明块：2 个中的 2 个。

<a id="axioms"></a>
## 公理
- `Quot.sound`（标准）
- `propext`（标准）

<a id="goals"></a>
## 证明目标
- **root0**（通过、已赋值、证明）
  `⊢ 0 + 0 = 0`
  证明策略：`rfl`
- **root1**（通过、已赋值、证明）
  `k : Nat`
  `⊢ k + 1 + 0 = k + 1`
  证明策略：`have ih := main k`； `omega`

<a id="lemmas"></a>
## 引理
- `EquationArms.main`（定理，EquationArms：3）
  `∀ (n : Nat), n + 0 = n`
  库：Decidable.byContradiction、Eq.symm、Eq.trans、Int.add_one_le_of_lt、Int.natCast_add、Int.sub_nonneg_of_le、Lean.Omega.Constraint.addInequality_sat、Lean.Omega.Constraint.not_sat'_of_isImpossible、 Lean.Omega.Int.add_congr、Lean.Omega.Int.ofNat_lt_of_lt、Lean.Omega.Int.sub_congr、Lean.Omega.LinearCombo.add_eval、Lean.Omega.LinearCombo.coordinate_eval_0、Lean.Omega.LinearCombo.sub_eval、Lean.Omega.tidy_sat、Nat.lt_or_gt_of_ne、Or.elim、 le_of_le_of_eq, of_decide_eq_true
