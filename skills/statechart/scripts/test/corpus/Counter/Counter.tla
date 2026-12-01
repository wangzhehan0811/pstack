---- MODULE Counter ----
EXTENDS Naturals
VARIABLE x
vars == <<x>>
Init == x = 0
Inc == x < 3 /\ x' = x + 1
Spec == Init /\ [][Inc]_vars
Low == x \in 0..1
StaysSmall == [](x <= 3)
====
\* Counter 测试规格：供状态图或证明分析工具验证对应场景。
