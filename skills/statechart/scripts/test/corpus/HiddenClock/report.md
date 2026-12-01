<a id="hiddenclock"></a>
# HiddenClock

TLC 探索到 2 个状态、2 次转移；图中绘制了 2 个状态和 1 条箭头。
有 1 次转移仍停留在同一个图表状态内，因此未绘制出来。
使用 `VIEW` 时，TLC 对视为等价的一组状态只保留一个代表。因此，箭头可能指向代表状态，而非该转移实际到达的状态。

<a id="endsatzero-breaks"></a>
## EndsAtZero 不成立
TLC 的反例保存在 `tlc-EndsAtZero.out`，包含 1 次转移：
0. `x=0 clock=0`
1. `Tick: x=1 clock=1`
执行会永久停留在状态 `x=1 clock=1`。
