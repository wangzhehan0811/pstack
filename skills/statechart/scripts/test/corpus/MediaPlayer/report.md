<a id="mediaplayer"></a>
# MediaPlayer

TLC 探索到 12 个状态、64 次转移；图中绘制了 7 个状态和 13 条箭头。
转移 `a call comes in` 会同时改变 `Playback` 和 `Volume`。
转移 `the track ends` 会同时改变 `Playback` 和 `Volume`。
转移 `you press stop` 会同时改变 `Playback` 和 `Volume`。

<a id="loudwhenstopped-breaks"></a>
## LoudWhenStopped 不成立
最短路径包含 1 次转移：
0. `Playback Stopped, Volume Normal volume`
1. `you turn it up: Playback Stopped, Volume Loud`

<a id="rules-that-hold"></a>
## 通过检查的规则
`TypeOK`、`NoDeadlock`、`EventuallyStops`
