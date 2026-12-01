<a id="counterrules"></a>
# CounterRules

TLC 探索到 2 个状态、1 次转移；图中绘制了 4 个状态和 3 条箭头。
有 2 个约束范围外的状态作为规则反例路径的终点，图中也包含这些状态。TLC 会在约束范围外的状态检查规则，但不会从这些状态继续探索。

<a id="notthree-breaks"></a>
## NotThree 不成立
最短路径包含 1 次转移：
0. `0`
1. `M!Jump: 3`

<a id="atmosttwo-breaks"></a>
## AtMostTwo 不成立
最短路径包含 1 次转移：
0. `0`
1. `M!Jump: 3`

<a id="nottwo-breaks"></a>
## NotTwo 不成立
最短路径包含 2 次转移：
0. `0`
1. `Step: 1`
2. `Step: 2`

<a id="rules-that-hold"></a>
## 通过检查的规则
`NoDeadlock`
