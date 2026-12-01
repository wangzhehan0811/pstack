<a id="hiddenclock"></a>
# 隐藏时钟

TLC 达到 2 个状态和 2 个步骤。该图表绘制了 2 个状态和 1 个箭头。
该图表不会绘制停留在一种图表状态的 1 个步骤。
对于 VIEW，TLC 为它视为相同的每组状态保留一个代表。箭头可以指向代表，而不是该步骤到达的状态。

<a id="endsatzero-breaks"></a>
## EndsAtZero 中断
TLC的反例在tlc-EndsAtZero.out中。它有 1 个步骤：
0. x=0 时钟=0
1. 勾选：x=1 时钟=1
运行永远停止在“x=1时钟=1”处。
