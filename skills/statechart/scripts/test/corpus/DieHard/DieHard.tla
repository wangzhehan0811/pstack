---- MODULE DieHard ----
\* 《虎胆龙威 3》中的经典水罐谜题：一个 3 加仑的水罐，一个 5 加仑的水罐，
\* 以及一处水源。目标是在大水罐中装入恰好 4 加仑水。
EXTENDS Naturals

VARIABLES big, small
vars == <<big, small>>

Min(m, n) == IF m < n THEN m ELSE n

TypeOK == small \in 0..3 /\ big \in 0..5

Init == big = 0 /\ small = 0

FillSmall == small' = 3 /\ big' = big
FillBig == big' = 5 /\ small' = small
EmptySmall == small' = 0 /\ big' = big
EmptyBig == big' = 0 /\ small' = small

SmallToBig ==
  /\ big' = Min(big + small, 5)
  /\ small' = small - (big' - big)

BigToSmall ==
  /\ small' = Min(big + small, 3)
  /\ big' = big - (small' - small)

Next ==
  \/ FillSmall \/ FillBig
  \/ EmptySmall \/ EmptyBig
  \/ SmallToBig \/ BigToSmall

Spec == Init /\ [][Next]_vars

\* 将谜题目标写成一条预期被违反的规则：TLC 的
\* 反例就是解决方案。
NotSolved == big # 4
====
\* DieHard 测试规格：供状态图或证明分析工具验证对应场景。
