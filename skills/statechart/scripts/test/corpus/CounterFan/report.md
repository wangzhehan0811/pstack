<a id="counterfan"></a>
# CounterFan

TLC 探索到 25 个状态、36 次转移；图中绘制了 25 个状态和 36 条箭头。

<a id="notdone-breaks"></a>
## NotDone 不成立
最短路径包含 2 次转移：
0. `done=FALSE x=0`
1. `Pick: done=FALSE x=1`
2. `Finish: done=TRUE x=1`

<a id="rules-that-hold"></a>
## 通过检查的规则
`NoDeadlock`
