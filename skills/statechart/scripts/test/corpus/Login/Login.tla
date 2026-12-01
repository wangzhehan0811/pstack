---- MODULE Login ----
\* 由 chart-to-tla.mjs 从 login.mmd 生成。
\* 每个区域对应一个变量，每个转移标签对应一个动作。
\* 从实际代码加入守卫条件和变量后，本文件即为权威来源。
\* statechart.mjs from-chart login.mmd 会保留本文件，执行检查，并与图表比较。

VARIABLES main
vars == <<main>>

\* 主区域
mainStates == {"Locked out", "Reset email sent", "Signed in", "Signed out", "Trying to sign in.Checking first try", "Trying to sign in.Checking last try", "Trying to sign in.Checking second try", "Trying to sign in.Wrong password, 1 try left", "Trying to sign in.Wrong password, 2 tries left"}

TypeOK ==
    /\ main \in mainStates

Init ==
    /\ main = "Signed out"

\* 密码是对的
ThePasswordIsRight ==
    /\ \/ (main = "Trying to sign in.Checking first try" /\ main' = "Signed in")
       \/ (main = "Trying to sign in.Checking second try" /\ main' = "Signed in")
       \/ (main = "Trying to sign in.Checking last try" /\ main' = "Signed in")

\* 密码错误
ThePasswordIsWrong ==
    /\ \/ (main = "Trying to sign in.Checking first try" /\ main' = "Trying to sign in.Wrong password, 2 tries left")
       \/ (main = "Trying to sign in.Checking second try" /\ main' = "Trying to sign in.Wrong password, 1 try left")
       \/ (main = "Trying to sign in.Checking last try" /\ main' = "Locked out")

\* 您提交密码
YouSubmitAPassword ==
    /\ \/ (main = "Trying to sign in.Wrong password, 2 tries left" /\ main' = "Trying to sign in.Checking second try")
       \/ (main = "Trying to sign in.Wrong password, 1 try left" /\ main' = "Trying to sign in.Checking last try")
       \/ (main = "Signed out" /\ main' = "Trying to sign in.Checking first try")

\* 您点击忘记密码
YouTapForgotPassword ==
    /\ \/ (main = "Trying to sign in.Checking first try" /\ main' = "Reset email sent")
       \/ (main = "Trying to sign in.Wrong password, 2 tries left" /\ main' = "Reset email sent")
       \/ (main = "Trying to sign in.Checking second try" /\ main' = "Reset email sent")
       \/ (main = "Trying to sign in.Wrong password, 1 try left" /\ main' = "Reset email sent")
       \/ (main = "Trying to sign in.Checking last try" /\ main' = "Reset email sent")
       \/ (main = "Locked out" /\ main' = "Reset email sent")

\* 15分钟过去了
S15MinutesPass ==
    /\ \/ (main = "Locked out" /\ main' = "Signed out")

\* 你设置了一个新密码
YouSetANewPassword ==
    /\ \/ (main = "Reset email sent" /\ main' = "Signed out")

\* 你退出
YouSignOut ==
    /\ \/ (main = "Signed in" /\ main' = "Signed out")

Next == ThePasswordIsRight \/ ThePasswordIsWrong \/ YouSubmitAPassword \/ YouTapForgotPassword \/ S15MinutesPass \/ YouSetANewPassword \/ YouSignOut

Spec == Init /\ [][Next]_vars

====
\* Login 测试规格：供状态图或证明分析工具验证对应场景。
