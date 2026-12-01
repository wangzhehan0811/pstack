<a id="counterguard"></a>
# CounterGuard

TLC 探索到 2 个状态、1 次转移；图中绘制了 2 个状态和 1 条箭头。
TLC 绘图运行以退出码 75 停止，因此图中只包含停止前已探索到的状态。

<a id="typeok-breaks"></a>
## TypeOK 不成立
TLC 找到了反例，保存在 `tlc-TypeOK.out`。

<a id="rules-not-checked"></a>
## 尚未检查的规则
`Lookup`、`NoDeadlock`
TLC 在完成这些规则的检查前以退出码 75 停止：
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
