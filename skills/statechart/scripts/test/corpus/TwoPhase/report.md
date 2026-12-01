<a id="twophase"></a>
# 两相

TLC达到了76个状态和192个步骤。该图表绘制了 10 个状态和 16 个箭头。
该图表不会绘制停留在一种图表状态的 59 个步骤。
步骤 RMPrepare 一次仅更改 r1 和 r2 之一。
步骤 RMChooseToAbort 一次仅更改 r1 和 r2 之一。
步骤 RMRcvAbortMsg 一次仅更改 r1 和 r2 之一。
步骤 RMRcvCommitMsg 一次仅更改 r1 和 r2 之一。

<a id="tcconsistent-breaks"></a>
## TC一致的中断
最短路径有 5 步：
0. 管理器初始化，r1 工作，r2 工作
1. RMChooseToAbort：管理器初始化，r1 工作，r2 中止
2. RMPrepare：管理器初始化，r1 准备就绪，r2 中止
3. TMRcvPrepared：管理器初始化，r1 准备就绪，r2 中止
4. TMCommit：管理器完成，r1 准备好，r2 中止
5. RMRcvCommitMsg：管理器完成，r1 已提交，r2 中止

<a id="rules-that-hold"></a>
## 通过检查的规则
TPTypeOK, NoDeadlock
