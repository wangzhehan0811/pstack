<a id="cleanmain"></a>
# Clean.main

验证通过。证明已经闭合，最多只依赖标准公理（Quot.sound, propext）。

文件：`Clean.lean` · 模块：`Clean` · Lean: `v4.34.1`
引理：共 3 个，绘制 3 个 · 证明块：共 3 个，绘制 3 个。

<a id="axioms"></a>
## 公理
- `Quot.sound` (标准公理)
- `propext` (标准公理)

<a id="goals"></a>
## 证明目标
- **root** (通过, 已赋值, 证明)
  `n : Nat`
  `⊢ ∃ k, double n = 2 * k`
  证明策略：`induction n with`
- **root.0 （基例）** (通过, 已赋值, 证明)
  `⊢ ∃ k, double 0 = 2 * k`
  证明策略：`refine ⟨0, ?_⟩`; `exact double_zero`
- **root.1 （归纳步骤）** (通过, 已赋值, 证明)
  `m : Nat`
  `ih : ∃ k, double m = 2 * k`
  `⊢ ∃ k, double (m + 1) = 2 * k`
  证明策略：`obtain ⟨k, hk⟩ := ih`; `refine ⟨k + 1, ?_⟩`; `rw [double_succ, hk]`; `omega`

<a id="lemmas"></a>
## 引理
- `Clean.main` (定理, Clean:14) — 每个自然数的两倍都是偶数。
  `∀ (n : Nat), ∃ k, Clean.double n = 2 * k`
  库依赖：`Decidable.byContradiction`、`Eq.symm`、`Eq.trans`、`Int.add_one_le_of_lt`、`Int.natCast_add`、`Int.natCast_mul`、`Int.sub_nonneg_of_le`、`Lean.Omega.Constraint.addInequality_sat`、`Lean.Omega.Constraint.not_sat'_of_isImpossible`、`Lean.Omega.Int.add_congr`、`Lean.Omega.Int.mul_congr`、`Lean.Omega.Int.ofNat_lt_of_lt`、`Lean.Omega.Int.sub_congr`、`Lean.Omega.LinearCombo.add_eval`、`Lean.Omega.LinearCombo.coordinate_eval_1`、`Lean.Omega.LinearCombo.mul_eval`、`Lean.Omega.LinearCombo.sub_eval`、`Lean.Omega.tidy_sat`、`Nat.lt_or_gt_of_ne`、`Or.elim`、`congrArg`、`le_of_le_of_eq`、`of_decide_eq_true`
- `Clean.double_succ` (定理, Clean:9) — 关于后继数加倍的辅助引理。
  `∀ (n : Nat), Clean.double (n + 1) = Clean.double n + 2`
  库依赖：`Decidable.byContradiction`、`Eq.symm`、`Eq.trans`、`Int.add_one_le_of_lt`、`Int.natCast_add`、`Int.sub_nonneg_of_le`、`Lean.Omega.Constraint.addInequality_sat`、`Lean.Omega.Constraint.not_sat'_of_isImpossible`、`Lean.Omega.Int.add_congr`、`Lean.Omega.Int.ofNat_lt_of_lt`、`Lean.Omega.Int.sub_congr`、`Lean.Omega.LinearCombo.add_eval`、`Lean.Omega.LinearCombo.coordinate_eval_0`、`Lean.Omega.LinearCombo.sub_eval`、`Lean.Omega.tidy_sat`、`Nat.lt_or_gt_of_ne`、`Or.elim`、`le_of_le_of_eq`、`of_decide_eq_true`
- `Clean.double_zero` (定理, Clean:4) — 零的两倍仍为零。
  `0 + 0 = 0`
