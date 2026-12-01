namespace WithSorry

/-- Unfinished helper lemma. -/
theorem bad_helper (n : Nat) : n + 1 > 0 := by
  sorry

theorem main (b : Bool) (n : Nat) : n + 1 > 0 := by
  cases b with
  | true =>
    exact bad_helper n
  | false =>
    sorry

end WithSorry
-- WithSorry 测试规格：供状态图或证明分析工具验证对应场景。
