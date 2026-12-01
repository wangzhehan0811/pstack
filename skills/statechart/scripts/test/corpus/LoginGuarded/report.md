<a id="loginguarded"></a>
# LoginGuarded

TLC 探索到 8 个状态、11 次转移；图中绘制了 7 个状态和 10 条箭头。
转移 `ThePasswordIsRight` 会同时改变 `Session` 和 `Tries`。
转移 `ThePasswordIsWrong` 会同时改变 `Session` 和 `Tries`。

<a id="rules-that-hold"></a>
## 通过检查的规则
`TypeOK`、`SignedInWhileLocked`、`NoDeadlock`
