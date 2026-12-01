---- MODULE DieHard ----
\* 《虎胆龙威 3》中的经典水罐拼图：一个 3 加仑的水罐，一个 5 加仑的水罐，
\* 和一个喷泉。在大壶中倒入正好 4 加仑的水。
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

\* 谜题的目标，写成应该打破的规则：TLC's
\* 反例就是解决方案。
NotSolved == big # 4
====
\* DieHard 测试规格：供状态图或证明分析工具验证对应场景。
