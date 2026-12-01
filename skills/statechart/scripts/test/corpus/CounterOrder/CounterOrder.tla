---- MODULE CounterOrder ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
A == x = 0 /\ x' = 1
B == x = 0 /\ x' = 9
Next == B \/ A
Spec == Init /\ [][Next]_x
Small == x < 5
Even == x % 2 = 0
====
\* CounterOrder 测试规格：供状态图或证明分析工具验证对应场景。
