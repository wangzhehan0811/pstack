<a id="counterjump"></a>
# CounterJump

TLC 探索到 6 个状态、5 次转移；图中绘制了 7 个状态和 6 条箭头。
有 1 个约束范围外的状态作为规则反例路径的终点，图中也包含这些状态。TLC 会在约束范围外的状态检查规则，但不会从这些状态继续探索。

<a id="notthree-breaks"></a>
## NotThree 不成立
最短路径包含 1 次转移：
0. `jumps=0 x=0`
1. `Jump: jumps=1 x=3`

<a id="rules-that-hold"></a>
## 通过检查的规则
`NoDeadlock`
