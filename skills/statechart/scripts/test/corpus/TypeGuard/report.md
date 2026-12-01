<a id="typeguard"></a>
# 类型卫士

TLC达到3个状态2个步骤。该图表绘制了 3 个状态和 2 个箭头。
TLC 通过出口 76 停止绘图运行，因此图表仅绘制停止前所达到的状态。

<a id="typeok-breaks"></a>
## TypeOK 中断
最短路径有 2 步：
0. 0
1. 下一页： 1
2. 下一页： 2

<a id="rules-not-checked"></a>
## 尚未检查的规则
NeedsTypeOK, NoDeadlock
在检查这些规则之前，TLC 在出口 76 处停止：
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
