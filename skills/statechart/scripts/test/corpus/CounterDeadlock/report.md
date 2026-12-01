<a id="counterdeadlock"></a>
# CounterDeadlock

TLC 探索到 4 个状态、3 次转移；图中绘制了 4 个状态和 4 条箭头。
有 1 次被约束排除的转移作为规则反例路径的末端，图中也包含这些转移。TLC 会检查这些转移所对应结果状态中的规则，但不会沿该转移继续探索。
图中只标记 TLC 实际报告的死锁。存在 CONSTRAINT 或 ACTION_CONSTRAINT 时，某个状态虽然在图中没有后续转移，却可能存在被约束排除的转移；TLC 不会因此将它判定为死锁。

<a id="notthree-breaks"></a>
## NotThree 不成立
最短路径包含 1 次转移：
0. `0`
1. `Jump: 3`

<a id="nodeadlock-breaks"></a>
## NoDeadlock 不成立
最短路径包含 3 次转移：
0. `0`
1. `Inc: 1`
2. `Inc: 2`
3. `Inc: 3`
