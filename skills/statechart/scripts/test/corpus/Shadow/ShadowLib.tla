---- MODULE ShadowLib ----
LOCAL Shadow == TRUE
LOCAL Shade == [](TRUE)
LOCAL I == INSTANCE ShadowSub WITH c <- Shadow
USE DEF Shadow, Shade
====
\* Shadow 测试规格：供状态图或证明分析工具验证对应场景。
