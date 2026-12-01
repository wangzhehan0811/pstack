namespace TermMode

open Classical in
theorem decidable_prop (P : Prop) : P ∨ ¬P :=
  em P

theorem main (P : Prop) : P ∨ ¬P :=
  decidable_prop P

end TermMode
-- TermMode 测试规格：供状态图或证明分析工具验证对应场景。
