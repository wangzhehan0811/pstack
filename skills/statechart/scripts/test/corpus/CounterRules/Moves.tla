---- MODULE Moves ----
EXTENDS Naturals

Jump(a, b) == b = a + 3
====
\* CounterRules 测试规格：供状态图或证明分析工具验证对应场景。
