<a id="typeguard"></a>
# TypeGuard

TLC 探索到 3 个状态、2 次转移；图中绘制了 3 个状态和 2 条箭头。
TLC 绘图运行以退出码 76 停止，因此图中只包含停止前已探索到的状态。

<a id="typeok-breaks"></a>
## TypeOK 不成立
最短路径包含 2 次转移：
0. `0`
1. `Next: 1`
2. `Next: 2`

<a id="rules-not-checked"></a>
## 尚未检查的规则
`NeedsTypeOK`、`NoDeadlock`
TLC 在完成这些规则的检查前以退出码 76 停止：
```
Error: Evaluating invariant NeedsTypeOK failed.
Attempted to apply tuple
<<"zero", "one">>
to integer 3 which is out of domain.
Error: The behavior up to this point is:
State 1: <Initial predicate>
x = 0

State 2: <Next line 6, col 9 to line 6, col 27 of module TypeGuard>
x = 1

State 3: <Next line 6, col 9 to line 6, col 27 of module TypeGuard>
x = 2
```
