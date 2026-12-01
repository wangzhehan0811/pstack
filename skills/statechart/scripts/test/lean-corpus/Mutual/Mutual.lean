namespace Mutual

mutual
  /-- 偶数步骤满足自反性。 -/
  theorem even_ge : ∀ n : Nat, n ≥ 0
    | 0 => by omega
    | k + 1 => by
      have _ := odd_ge k
      omega

  /-- 奇数步骤满足自反性。 -/
  theorem odd_ge : ∀ n : Nat, n ≥ 0
    | 0 => by omega
    | k + 1 => by
      have _ := even_ge k
      omega
end

/-- 组合两个相互递归的定理。 -/
theorem main (n : Nat) : n ≥ 0 ∧ n ≥ 0 := by
  exact ⟨even_ge n, odd_ge n⟩

end Mutual
-- Mutual 测试规格：供状态图或证明分析工具验证对应场景。
