namespace InlineSubproof

theorem main (n : Nat) : n + 0 = n := by
  have h : 1 + 1 = 2 := by decide
  have _ := h
  omega

end InlineSubproof
-- InlineSubproof 测试规格：供状态图或证明分析工具验证对应场景。
