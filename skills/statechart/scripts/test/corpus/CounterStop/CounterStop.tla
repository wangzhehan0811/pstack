---- MODULE CounterStop ----
EXTENDS Naturals

VARIABLES x

Init == x = 0

Inc == x < 3 /\ x' = x + 1

Spec == Init /\ [][Inc]_x

Small == x < 3

TypeOK == x \in 0..3
====
\* CounterStop 测试规格：供状态图或证明分析工具验证对应场景。
