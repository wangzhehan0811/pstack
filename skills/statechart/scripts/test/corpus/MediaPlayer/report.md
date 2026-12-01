<a id="mediaplayer"></a>
# 媒体播放器

TLC达到了12个状态和64个步骤。该图表绘制了 7 个状态和 13 个箭头。
来电的步骤会同时更改播放和音量。
曲目结束的步骤同时改变播放和音量。
您按停止的步骤会同时更改播放和音量。

<a id="loudwhenstopped-breaks"></a>
## LoudWhenStopped 中断
最短路径有 1 步：
0. 播放停止，音量正常音量
1. 你把它调大：播放停止，音量大声

<a id="rules-that-hold"></a>
## 通过检查的规则
TypeOK, NoDeadlock, EventuallyStops
