<a id="twophasefixed"></a>
# TwoPhaseFixed

TLC 探索到 56 个状态、142 次转移；图中绘制了 10 个状态和 12 条箭头。
有 45 次转移仍停留在同一个图表状态内，因此未绘制出来。
转移 `RMPrepare` 每次只改变 `r1` 和 `r2` 中的一个。
转移 `RMChooseToAbort` 每次只改变 `r1` 和 `r2` 中的一个。
转移 `RMRcvAbortMsg` 每次只改变 `r1` 和 `r2` 中的一个。
转移 `RMRcvCommitMsg` 每次只改变 `r1` 和 `r2` 中的一个。

<a id="rules-that-hold"></a>
## 通过检查的规则
`TPTypeOK`、`TCConsistent`、`NoDeadlock`
