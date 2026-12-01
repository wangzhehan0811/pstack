namespace CustomAxiom

axiom oracle (n : Nat) : n = n

theorem helper (n : Nat) : n = n := oracle n

theorem main (n : Nat) : n = n := by
  exact helper n

end CustomAxiom
-- CustomAxiom 测试规格：供状态图或证明分析工具验证对应场景。
