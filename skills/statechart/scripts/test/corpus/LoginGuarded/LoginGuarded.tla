---- MODULE LoginGuarded ----
\* 由 chart-to-tla.mjs 从 login-guarded.mmd 生成。
\* 每个区域对应一个变量，每个转移标签对应一个动作。
\* 从实际代码加入守卫条件和变量后，本文件即为权威来源。
\* statechart.mjs from-chart login-guarded.mmd 会保留本文件，执行检查，并与图表比较。

VARIABLES session, wrongTries
vars == <<session, wrongTries>>

\* 会话区域
sessionStates == {"Checking the password", "Signed in", "Signed out"}
\* 错误尝试次数区域
wrongTriesStates == {"1 wrong try", "2 wrong tries", "Locked out", "No wrong tries"}

TypeOK ==
    /\ session \in sessionStates
    /\ wrongTries \in wrongTriesStates

Init ==
    /\ session = "Signed out"
    /\ wrongTries = "No wrong tries"

\* 您提交密码
YouSubmitAPassword ==
    /\ \/ (session = "Signed out" /\ ~(wrongTries = "Locked out") /\ session' = "Checking the password")
    /\ UNCHANGED <<wrongTries>>

\* 密码是对的
ThePasswordIsRight ==
    /\ (session \in {"Checking the password"} \/ (wrongTries = "1 wrong try" /\ session = "Checking the password") \/ (wrongTries = "2 wrong tries" /\ session = "Checking the password"))
    /\ \/ (session = "Checking the password" /\ session' = "Signed in")
       \/ (session \notin {"Checking the password"} /\ UNCHANGED session)
    /\ \/ (wrongTries = "1 wrong try" /\ session = "Checking the password" /\ wrongTries' = "No wrong tries")
       \/ (wrongTries = "2 wrong tries" /\ session = "Checking the password" /\ wrongTries' = "No wrong tries")
       \/ (~((wrongTries = "1 wrong try" /\ session = "Checking the password") \/ (wrongTries = "2 wrong tries" /\ session = "Checking the password")) /\ UNCHANGED wrongTries)

\* 密码错误
ThePasswordIsWrong ==
    /\ (session \in {"Checking the password"} \/ (wrongTries = "No wrong tries" /\ session = "Checking the password") \/ (wrongTries = "1 wrong try" /\ session = "Checking the password") \/ (wrongTries = "2 wrong tries" /\ session = "Checking the password"))
    /\ \/ (session = "Checking the password" /\ session' = "Signed out")
       \/ (session \notin {"Checking the password"} /\ UNCHANGED session)
    /\ \/ (wrongTries = "No wrong tries" /\ session = "Checking the password" /\ wrongTries' = "1 wrong try")
       \/ (wrongTries = "1 wrong try" /\ session = "Checking the password" /\ wrongTries' = "2 wrong tries")
       \/ (wrongTries = "2 wrong tries" /\ session = "Checking the password" /\ wrongTries' = "Locked out")
       \/ (~((wrongTries = "No wrong tries" /\ session = "Checking the password") \/ (wrongTries = "1 wrong try" /\ session = "Checking the password") \/ (wrongTries = "2 wrong tries" /\ session = "Checking the password")) /\ UNCHANGED wrongTries)

\* 你退出
YouSignOut ==
    /\ \/ (session = "Signed in" /\ session' = "Signed out")
    /\ UNCHANGED <<wrongTries>>

\* 15分钟过去了
S15MinutesPass ==
    /\ \/ (wrongTries = "Locked out" /\ wrongTries' = "No wrong tries")
    /\ UNCHANGED <<session>>

Next == YouSubmitAPassword \/ ThePasswordIsRight \/ ThePasswordIsWrong \/ YouSignOut \/ S15MinutesPass

Spec == Init /\ [][Next]_vars

\* 被锁定的帐户在锁定结束之前永远不会登录。
SignedInWhileLocked == ~(session = "Signed in" /\ wrongTries = "Locked out")

====
\* LoginGuarded 测试规格：供状态图或证明分析工具验证对应场景。
