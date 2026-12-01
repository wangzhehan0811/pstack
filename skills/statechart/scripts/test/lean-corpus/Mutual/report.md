<a id="mutualmain"></a>
# Mutual.main

验证通过。证明已经闭合，最多只依赖标准公理（Quot.sound, propext）。

文件：`Mutual.lean` · 模块：`Mutual` · Lean: `v4.34.1`
引理：共 3 个，绘制 3 个 · 证明块：共 1 个，绘制 1 个。

<a id="axioms"></a>
## 公理
- `Quot.sound` (标准公理)
- `propext` (标准公理)

<a id="goals"></a>
## 证明目标
- **root** (通过, 已赋值, 证明)
  `n : Nat`
  `⊢ n ≥ 0 ∧ n ≥ 0`
  证明策略：`exact ⟨even_ge n, odd_ge n⟩`

<a id="lemmas"></a>
## 引理
- `Mutual.main` (定理, Mutual:20) — 组合两个相互递归的定理。
  `∀ (n : Nat), n ≥ 0 ∧ n ≥ 0`
- `Mutual.even_ge` (定理, Mutual:5) — 偶数步骤满足自反性。
  `∀ (n : Nat), n ≥ 0`
  库依赖：`Decidable.byContradiction`、`Eq.symm`、`Eq.trans`、`Int.add_one_le_of_lt`、`Int.natCast_add`、`Int.sub_nonneg_of_le`、`Lean.Omega.Constraint.addInequality_sat`、`Lean.Omega.Constraint.combine_sat'`、`Lean.Omega.Constraint.not_sat'_of_isImpossible`、`Lean.Omega.Int.add_congr`、`Lean.Omega.Int.ofNat_le_of_le`、`Lean.Omega.Int.ofNat_lt_of_lt`、`Lean.Omega.Int.sub_congr`、`Lean.Omega.LinearCombo.add_eval`、`Lean.Omega.LinearCombo.coordinate_eval_0`、`Lean.Omega.LinearCombo.sub_eval`、`Lean.Omega.tidy_sat`、`Nat.lt_of_not_le`、`le_of_le_of_eq`、`of_decide_eq_true`
- `Mutual.odd_ge` (定理, Mutual:12) — 奇数步骤满足自反性。
  `∀ (n : Nat), n ≥ 0`
  库依赖：`Decidable.byContradiction`、`Eq.symm`、`Eq.trans`、`Int.add_one_le_of_lt`、`Int.natCast_add`、`Int.sub_nonneg_of_le`、`Lean.Omega.Constraint.addInequality_sat`、`Lean.Omega.Constraint.combine_sat'`、`Lean.Omega.Constraint.not_sat'_of_isImpossible`、`Lean.Omega.Int.add_congr`、`Lean.Omega.Int.ofNat_le_of_le`、`Lean.Omega.Int.ofNat_lt_of_lt`、`Lean.Omega.Int.sub_congr`、`Lean.Omega.LinearCombo.add_eval`、`Lean.Omega.LinearCombo.coordinate_eval_0`、`Lean.Omega.LinearCombo.sub_eval`、`Lean.Omega.tidy_sat`、`Nat.lt_of_not_le`、`le_of_le_of_eq`、`of_decide_eq_true`
