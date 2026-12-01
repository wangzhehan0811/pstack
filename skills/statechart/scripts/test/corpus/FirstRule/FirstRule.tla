---- MODULE FirstRule ----
EXTENDS Naturals
VARIABLE x

Init == x = 0
Next == x < 3 /\ x' = x + 1

NotOne == x # 1
NotOneOrThree == x \notin {1, 3}
AlsoNotOne == x # 1
====
\* FirstRule 测试规格：供状态图或证明分析工具验证对应场景。
