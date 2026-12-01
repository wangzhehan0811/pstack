<a id="counterorder"></a>
# 还单

TLC 达到 2 个状态和 1 个步骤。该图表绘制了 3 个状态和 2 个箭头。
1 约束之外的状态结束规则的路径，并且图表包含它。 TLC 检查约束之外的状态中的规则，但不探索过去的状态。
该图表仅标记 TLC 报告的死锁。在 CONSTRAINT 或 ACTION_CONSTRAINT 下，图表中没有步骤的状态仍然可以具有约束遗漏的步骤，并且 TLC 不会将其计为死锁。

<a id="nodeadlock-breaks"></a>
## 无死锁中断
最短路径有 1 步：
0. 0
1. A: 1

<a id="even-breaks"></a>
## 甚至休息
最短路径有 1 步：
0. 0
1. B: 9
