namespace ErrorTactic

theorem main (b : Bool) (n : Nat) : n + 1 = 0 := by
  cases b with
  | true => rfl
  | false => omega

end ErrorTactic
-- ErrorTactic 测试规格：供状态图或证明分析工具验证对应场景。
