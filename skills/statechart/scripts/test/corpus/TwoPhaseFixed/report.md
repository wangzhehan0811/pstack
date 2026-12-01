<a id="twophasefixed"></a>
# 两相固定式

TLC达到了56个状态和142个步骤。该图表绘制了 10 个状态和 12 个箭头。
该图表不会绘制处于一种图表状态的 45 个步骤。
步骤 RMPrepare 一次仅更改 r1 和 r2 之一。
步骤 RMChooseToAbort 一次仅更改 r1 和 r2 之一。
步骤 RMRcvAbortMsg 一次仅更改 r1 和 r2 之一。
步骤 RMRcvCommitMsg 一次仅更改 r1 和 r2 之一。

<a id="rules-that-hold"></a>
## 通过检查的规则
TPTypeOK, TCConsistent, NoDeadlock
