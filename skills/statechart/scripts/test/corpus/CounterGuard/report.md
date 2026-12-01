<a id="counterguard"></a>
# 反卫士

TLC 达到 2 个状态和 1 个步骤。该图表绘制了 2 个状态和 1 个箭头。
TLC 通过出口 75 停止绘图运行，因此图表仅绘制停止前所达到的状态。

<a id="typeok-breaks"></a>
## TypeOK 中断
TLC找到了一个反例。它位于 tlc-TypeOK.out。

<a id="rules-not-checked"></a>
## 尚未检查的规则
Lookup, NoDeadlock
在检查这些规则之前，TLC 在出口 75 处停止：
```
Error: Evaluating invariant Lookup failed.
Attempted to apply tuple
<<"zero", "one">>
to integer 3 which is out of domain.
Error: The behavior up to this point is:
State 1: <Initial predicate>
x = 0

State 2: <Next line 6, col 9 to line 6, col 18 of module CounterGuard>
x = 1

State 3: <Next line 6, col 9 to line 6, col 18 of module CounterGuard>
x = 2

Error: The error occurred when TLC was evaluating the nested
expressions at the following positions:
0. Line 12, column 11 to line 12, column 30 in CounterGuard
1. Line 12, column 11 to line 12, column 21 in CounterGuard
```
