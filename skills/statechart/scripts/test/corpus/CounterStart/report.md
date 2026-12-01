<a id="counterstart"></a>
# CounterStart

TLC 探索到 3 个状态、2 次转移；图中绘制了 4 个状态和 2 条箭头。
有 1 个约束范围外的状态作为规则反例路径的终点，图中也包含这些状态。TLC 会在约束范围外的状态检查规则，但不会从这些状态继续探索。

<a id="typeok-breaks"></a>
## TypeOK 不成立
最短路径包含 0 次转移：
0. `7`

<a id="rules-that-hold"></a>
## 通过检查的规则
`NoDeadlock`
