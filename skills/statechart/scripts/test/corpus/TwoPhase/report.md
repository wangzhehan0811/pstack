<a id="twophase"></a>
# TwoPhase

TLC 探索到 76 个状态、192 次转移；图中绘制了 10 个状态和 16 条箭头。
有 59 次转移仍停留在同一个图表状态内，因此未绘制出来。
转移 `RMPrepare` 每次只改变 `r1` 和 `r2` 中的一个。
转移 `RMChooseToAbort` 每次只改变 `r1` 和 `r2` 中的一个。
转移 `RMRcvAbortMsg` 每次只改变 `r1` 和 `r2` 中的一个。
转移 `RMRcvCommitMsg` 每次只改变 `r1` 和 `r2` 中的一个。

<a id="tcconsistent-breaks"></a>
## TCConsistent 不成立
最短路径包含 5 次转移：
0. `Manager init, r1 working, r2 working`
1. `RMChooseToAbort: Manager init, r1 working, r2 aborted`
2. `RMPrepare: Manager init, r1 prepared, r2 aborted`
3. `TMRcvPrepared: Manager init, r1 prepared, r2 aborted`
4. `TMCommit: Manager done, r1 prepared, r2 aborted`
5. `RMRcvCommitMsg: Manager done, r1 committed, r2 aborted`

<a id="rules-that-hold"></a>
## 通过检查的规则
`TPTypeOK`、`NoDeadlock`
