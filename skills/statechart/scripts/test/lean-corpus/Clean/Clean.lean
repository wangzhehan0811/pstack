namespace Clean

/-- 零的两倍仍为零。 -/
theorem double_zero : 0 + 0 = 0 := rfl

def double (n : Nat) : Nat := n + n

/-- 关于后继数加倍的辅助引理。 -/
theorem double_succ (n : Nat) : double (n + 1) = double n + 2 := by
  simp [double]
  omega

/-- 每个自然数的两倍都是偶数。 -/
theorem main (n : Nat) : ∃ k, double n = 2 * k := by
  induction n with
  | zero =>
    refine ⟨0, ?_⟩
    exact double_zero
  | succ m ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨k + 1, ?_⟩
    rw [double_succ, hk]
    omega

end Clean
-- Clean 测试规格：供状态图或证明分析工具验证对应场景。
