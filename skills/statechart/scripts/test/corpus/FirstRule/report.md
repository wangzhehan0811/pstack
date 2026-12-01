<a id="firstrule"></a>
# FirstRule

TLC 探索到 4 个状态、3 次转移；图中绘制了 4 个状态和 3 条箭头。

<a id="notone-breaks"></a>
## NotOne 不成立
最短路径包含 1 次转移：
0. `0`
1. `Next: 1`

<a id="notoneorthree-breaks"></a>
## NotOneOrThree 不成立
最短路径包含 1 次转移：
0. `0`
1. `Next: 1`

<a id="alsonotone-breaks"></a>
## AlsoNotOne 不成立
最短路径包含 1 次转移：
0. `0`
1. `Next: 1`

<a id="nodeadlock-breaks"></a>
## NoDeadlock 不成立
最短路径包含 3 次转移：
0. `0`
1. `Next: 1`
2. `Next: 2`
3. `Next: 3`
