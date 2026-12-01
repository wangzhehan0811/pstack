<a id="mediaplayerfixed"></a>
# MediaPlayerFixed

TLC 探索到 11 个状态、57 次转移；图中绘制了 7 个状态和 13 条箭头。
转移 `a call comes in` 会同时改变 `Playback` 和 `Volume`。
转移 `you press stop` 会同时改变 `Playback` 和 `Volume`。
转移 `the track ends` 会同时改变 `Playback` 和 `Volume`。

<a id="rules-that-hold"></a>
## 通过检查的规则
`TypeOK`、`LoudWhenStopped`、`NoDeadlock`
