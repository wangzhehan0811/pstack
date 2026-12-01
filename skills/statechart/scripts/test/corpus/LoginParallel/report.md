<a id="loginparallel"></a>
# LoginParallel

TLC 探索到 12 个状态、29 次转移；图中绘制了 7 个状态和 10 条箭头。
转移 `ThePasswordIsWrong` 会同时改变 `Session` 和 `Tries`。
转移 `ThePasswordIsRight` 会同时改变 `Session` 和 `Tries`。

<a id="signedinwhilelocked-breaks"></a>
## SignedInWhileLocked 不成立
最短路径包含 5 次转移：
0. `Session Signed out, Tries No wrong tries`
1. `ThePasswordIsWrong: Session Signed out, Tries 1 wrong try`
2. `ThePasswordIsWrong: Session Signed out, Tries 2 wrong tries`
3. `ThePasswordIsWrong: Session Signed out, Tries Locked out`
4. `YouSubmitAPassword: Session Checking the password, Tries Locked out`
5. `ThePasswordIsRight: Session Signed in, Tries Locked out`

<a id="rules-that-hold"></a>
## 通过检查的规则
`TypeOK`、`NoDeadlock`
