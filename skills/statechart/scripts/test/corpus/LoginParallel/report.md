<a id="loginparallel"></a>
# 登录并行

TLC达到了12个状态和29个步骤。该图表绘制了 7 个状态和 10 个箭头。
ThePasswordIsWrong 步骤同时更改 Session 和 Tries。
ThePasswordIsRight 步骤同时更改 Session 和 Tries。

<a id="signedinwhilelocked-breaks"></a>
## SignedInWhileLocked 中断
最短路径有 5 步：
0. 会话已退出，尝试没有错误的尝试
1. ThePasswordIsWrong：会话已退出，尝试 1 次错误的尝试
2. ThePasswordIsWrong：会话已退出，尝试了 2 次错误的尝试
3. 密码错误：会话已注销，尝试已锁定
4. YouSubmitAPassword：会话检查密码，尝试锁定
5. ThePasswordIsRight：会话已登录，尝试被锁定

<a id="rules-that-hold"></a>
## 通过检查的规则
TypeOK, NoDeadlock
