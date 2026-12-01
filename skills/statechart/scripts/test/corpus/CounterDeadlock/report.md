<a id="counterdeadlock"></a>
# 反死锁

TLC达到4个状态3个步骤。该图表绘制了 4 个状态和 4 个箭头。
约束排除的 1 个步骤结束了规则的路径，并且图表包含它。 TLC 在执行此步骤后检查规则，但不执行该步骤。
该图表仅标记 TLC 报告的死锁。在 CONSTRAINT 或 ACTION_CONSTRAINT 下，图表中没有步骤的状态仍然可以具有约束遗漏的步骤，并且 TLC 不会将其计为死锁。

<a id="notthree-breaks"></a>
## 没有三断
最短路径有 1 步：
0. 0
1. 跳跃：3

<a id="nodeadlock-breaks"></a>
## 无死锁中断
最短路径有 3 步：
0. 0
1. 公司：1
2. 公司：2
3. 公司：3
