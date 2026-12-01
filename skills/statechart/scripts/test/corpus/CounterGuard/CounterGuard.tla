---- MODULE CounterGuard ----
EXTENDS Naturals
VARIABLE x

Init == x = 0
Next == x' = x + 1

Small == x < 2

TypeOK == x \in 0..1
Name == <<"zero", "one">>
Lookup == Name[x + 1] # "none"
====
\* CounterGuard 测试规格：供状态图或证明分析工具验证对应场景。
