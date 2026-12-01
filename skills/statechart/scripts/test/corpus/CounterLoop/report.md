<a id="counterloop"></a>
# 反循环

TLC达到了3个状态和3个步骤。该图表绘制了 3 个状态和 3 个箭头。

<a id="reachesthree-breaks"></a>
## 达到三破
TLC的反例在tlc-ReachesThree.out中。它有 3 个步骤：
0. 0
1. 上：1
2. 上：2
3. 背部：1
运行永远循环“1”和“2”。

<a id="rules-that-hold"></a>
## 通过检查的规则
NoDeadlock
