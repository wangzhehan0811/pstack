<a id="mediaplayerprops"></a>
# 媒体播放器道具

TLC达到了12个状态和64个步骤。该图表绘制了 7 个状态和 13 个箭头。
来电的步骤会同时更改播放和音量。
曲目结束的步骤同时改变播放和音量。
您按停止的步骤会同时更改播放和音量。

<a id="eventuallyplays-breaks"></a>
## 最终播放休息
TLC的反例在tlc-EventuallyPlays.out中。它有 0 个步骤：
0. 播放停止，音量正常音量
运行永远停止在“播放停止，音量正常”状态。

<a id="quietwhenstopped-breaks"></a>
## QuietWhenStopped 中断
TLC的反例在tlc-QuietWhenStopped.out中。它有 1 个步骤：
0. 播放停止，音量正常音量
1. 你把它调大：播放停止，音量大声

<a id="rules-that-hold"></a>
## 通过检查的规则
TypeOK, NoDeadlock, EventuallyStops, StaysTyped
