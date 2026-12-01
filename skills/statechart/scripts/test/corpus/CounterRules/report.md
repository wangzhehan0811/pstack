<a id="counterrules"></a>
# 反规则

TLC 达到 2 个状态和 1 个步骤。该图表绘制了 4 个状态和 3 个箭头。
约束之外的 2 个状态各自结束一条规则的路径，并且图表包含它们。 TLC 检查约束之外的状态中的规则，但不探索过去的状态。

<a id="notthree-breaks"></a>
## 没有三断
最短路径有 1 步：
0. 0
1. M！跳跃：3

<a id="atmosttwo-breaks"></a>
## 最多两次休息
最短路径有 1 步：
0. 0
1. M！跳跃：3

<a id="nottwo-breaks"></a>
## 没有两次休息
最短路径有 2 步：
0. 0
1. 步骤：1
2. 步骤：2

<a id="rules-that-hold"></a>
## 通过检查的规则
NoDeadlock
