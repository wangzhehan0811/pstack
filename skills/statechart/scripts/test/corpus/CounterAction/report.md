<a id="counteraction"></a>
# CounterAction

TLC 探索到 5 个状态、4 次转移；图中绘制了 5 个状态和 5 条箭头。
有 1 次被约束排除的转移作为规则反例路径的末端，图中也包含这些转移。TLC 会检查这些转移所对应结果状态中的规则，但不会沿该转移继续探索。

<a id="notthree-breaks"></a>
## NotThree 不成立
最短路径包含 1 次转移：
0. `0`
1. `Jump: 3`

<a id="notfour-breaks"></a>
## NotFour 不成立
最短路径包含 4 次转移：
0. `0`
1. `Inc: 1`
2. `Inc: 2`
3. `Inc: 3`
4. `Inc: 4`

<a id="rules-that-hold"></a>
## 通过检查的规则
`NoDeadlock`
