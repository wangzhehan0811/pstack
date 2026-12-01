<a id="counterorder"></a>
# CounterOrder

TLC 探索到 2 个状态、1 次转移；图中绘制了 3 个状态和 2 条箭头。
有 1 个约束范围外的状态作为规则反例路径的终点，图中也包含这些状态。TLC 会在约束范围外的状态检查规则，但不会从这些状态继续探索。
图中只标记 TLC 实际报告的死锁。存在 CONSTRAINT 或 ACTION_CONSTRAINT 时，某个状态虽然在图中没有后续转移，却可能存在被约束排除的转移；TLC 不会因此将它判定为死锁。

<a id="nodeadlock-breaks"></a>
## NoDeadlock 不成立
最短路径包含 1 次转移：
0. `0`
1. `A: 1`

<a id="even-breaks"></a>
## Even 不成立
最短路径包含 1 次转移：
0. `0`
1. `B: 9`
