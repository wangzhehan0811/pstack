<a id="mediaplayerprops"></a>
# MediaPlayerProps

TLC 探索到 12 个状态、64 次转移；图中绘制了 7 个状态和 13 条箭头。
转移 `a call comes in` 会同时改变 `Playback` 和 `Volume`。
转移 `the track ends` 会同时改变 `Playback` 和 `Volume`。
转移 `you press stop` 会同时改变 `Playback` 和 `Volume`。

<a id="eventuallyplays-breaks"></a>
## EventuallyPlays 不成立
TLC 的反例保存在 `tlc-EventuallyPlays.out`，包含 0 次转移：
0. `Playback Stopped, Volume Normal volume`
执行会永久停留在状态 `Playback Stopped, Volume Normal volume`。

<a id="quietwhenstopped-breaks"></a>
## QuietWhenStopped 不成立
TLC 的反例保存在 `tlc-QuietWhenStopped.out`，包含 1 次转移：
0. `Playback Stopped, Volume Normal volume`
1. `you turn it up: Playback Stopped, Volume Loud`

<a id="rules-that-hold"></a>
## 通过检查的规则
`TypeOK`、`NoDeadlock`、`EventuallyStops`、`StaysTyped`
