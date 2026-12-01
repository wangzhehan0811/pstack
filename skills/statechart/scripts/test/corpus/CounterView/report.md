<a id="counterview"></a>
# CounterView

TLC 探索到 5 个状态、4 次转移；图中绘制了 4 个状态和 5 条箭头。
有 1 个约束范围外的状态作为规则反例路径的终点，图中也包含这些状态。TLC 会在约束范围外的状态检查规则，但不会从这些状态继续探索。
有 1 次被约束排除的转移作为规则反例路径的末端，图中也包含这些转移。TLC 会检查这些转移所对应结果状态中的规则，但不会沿该转移继续探索。

<a id="notodd-breaks"></a>
## NotOdd 不成立
最短路径包含 1 次转移：
0. `0`
1. `Inc: odd`

<a id="notthree-breaks"></a>
## NotThree 不成立
最短路径包含 1 次转移：
0. `0`
1. `Jump: odd`

<a id="notfive-breaks"></a>
## NotFive 不成立
最短路径包含 5 次转移：
0. `0`
1. `Inc: odd`
2. `Inc: 2`
3. `Inc: odd`
4. `Inc: 4`
5. `Inc: odd`

<a id="rules-that-hold"></a>
## 通过检查的规则
`NoDeadlock`
