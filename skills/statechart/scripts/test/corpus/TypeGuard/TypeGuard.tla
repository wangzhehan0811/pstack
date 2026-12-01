---- MODULE TypeGuard ----
EXTENDS Naturals
VARIABLE x

Init == x = 0
Next == x < 2 /\ x' = x + 1

TypeOK == x \in 0..1
Name == <<"zero", "one">>
NeedsTypeOK == Name[x + 1] # "none"
====
\* TypeGuard 测试规格：供状态图或证明分析工具验证对应场景。
