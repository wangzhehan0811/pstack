---- MODULE CounterSteps ----
EXTENDS Naturals
VARIABLE x
Up == x < 2 /\ x' = x + 1
Back == x = 2 /\ x' = 1
====
\* CounterInstance 测试规格：供状态图或证明分析工具验证对应场景。
