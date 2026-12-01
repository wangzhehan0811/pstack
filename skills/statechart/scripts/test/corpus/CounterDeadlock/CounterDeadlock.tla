---- MODULE CounterDeadlock ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Inc == x < 3 /\ x' = x + 1
Jump == x = 0 /\ x' = 3
Next == Inc \/ Jump
Spec == Init /\ [][Next]_x
NoJump == ~(x = 0 /\ x' = 3)
NotThree == x # 3
====
\* CounterDeadlock 测试规格：供状态图或证明分析工具验证对应场景。
