<a id="diehard"></a>
# DieHard

TLC 探索到 16 个状态、96 次转移；图中绘制了 16 个状态和 58 条箭头。
有 38 次转移仍停留在同一个图表状态内，因此未绘制出来。

<a id="notsolved-breaks"></a>
## NotSolved 不成立
最短路径包含 6 次转移：
0. `big=0 small=0`
1. `FillBig: big=5 small=0`
2. `BigToSmall: big=2 small=3`
3. `EmptySmall: big=2 small=0`
4. `BigToSmall: big=0 small=2`
5. `FillBig: big=5 small=2`
6. `BigToSmall: big=4 small=3`

<a id="rules-that-hold"></a>
## 通过检查的规则
`TypeOK`、`NoDeadlock`
