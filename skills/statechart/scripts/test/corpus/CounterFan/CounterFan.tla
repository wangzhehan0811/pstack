---- MODULE CounterFan ----
EXTENDS Naturals
VARIABLES x, done
Init == x = 0 /\ done = FALSE
Pick == ~done /\ x = 0 /\ x' \in 1..12 /\ UNCHANGED done
Finish == ~done /\ x > 0 /\ done' = TRUE /\ UNCHANGED x
Again == done /\ x' = 0 /\ done' = FALSE
Next == Pick \/ Finish \/ Again
Spec == Init /\ [][Next]_<<x, done>>
NotDone == ~done
====
\* CounterFan 测试规格：供状态图或证明分析工具验证对应场景。
