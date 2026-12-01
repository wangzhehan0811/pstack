namespace EquationArms

theorem main : ∀ n : Nat, n + 0 = n
  | 0 => by rfl
  | k + 1 => by
    have ih := main k
    omega

end EquationArms
-- EquationArms 测试规格：供状态图或证明分析工具验证对应场景。
