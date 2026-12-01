---- MODULE SpacedNames ----
VARIABLES s, t
Init == s = "" /\ t = "z"
Go == s = "" /\ s' \in {"a", "a b"} /\ t' = IF s' = "a" THEN "z" ELSE "c"
Stop == s \in {"a", "a b"} /\ s' = "!" /\ t' = t
Next == Go \/ Stop
Spec == Init /\ [][Next]_<<s, t>>
Going == s # "!"
====
\* SpacedNames 测试规格：供状态图或证明分析工具验证对应场景。
