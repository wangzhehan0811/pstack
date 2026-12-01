<a id="counterinstance"></a>
# CounterInstance

TLC 探索到 3 个状态、3 次转移；图中绘制了 3 个状态和 3 条箭头。

<a id="reachesthree-breaks"></a>
## ReachesThree 不成立
TLC 的反例保存在 `tlc-ReachesThree.out`，包含 3 次转移：
0. `0`
1. `C!Up: 1`
2. `C!Up: 2`
3. `C!Back: 1`
执行会在 `1` 和 `2` 之间无限循环。

<a id="rules-that-hold"></a>
## 通过检查的规则
`NoDeadlock`
