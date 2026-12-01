<a id="spacednames"></a>
# SpacedNames

TLC 探索到 5 个状态、4 次转移；图中绘制了 5 个状态和 4 条箭头。

<a id="going-breaks"></a>
## Going 不成立
最短路径包含 2 次转移：
0. `s="" t="z"`
1. `Go: s="a" t="z"`
2. `Stop: s="!" t="z"`

<a id="nodeadlock-breaks"></a>
## NoDeadlock 不成立
最短路径包含 2 次转移：
0. `s="" t="z"`
1. `Go: s="a" t="z"`
2. `Stop: s="!" t="z"`
