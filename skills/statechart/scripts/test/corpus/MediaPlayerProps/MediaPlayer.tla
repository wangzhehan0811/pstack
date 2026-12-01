---- MODULE MediaPlayer ----
\* 由 chart-to-tla.mjs 从 media-player-fixed.mmd 生成。
\* 每个区域对应一个变量，每个转移标签对应一个动作。
\* 从实际代码加入守卫条件和变量后，本文件即为权威来源。
\* statechart.mjs from-chart media-player-fixed.mmd 会保留本文件，执行检查，并与图表比较。

VARIABLES playback, volume
vars == <<playback, volume>>

\* 播放区域
playbackStates == {"Buffering", "Paused", "Playing", "Stopped"}
\* 音量区域
volumeStates == {"Loud", "Muted", "Normal volume"}

TypeOK ==
    /\ playback \in playbackStates
    /\ volume \in volumeStates

Init ==
    /\ playback = "Stopped"
    /\ volume = "Normal volume"

\* 你按播放键
YouPressPlay ==
    /\ \/ (playback = "Stopped" /\ playback' = "Buffering")
       \/ (playback = "Paused" /\ playback' = "Playing")
    /\ UNCHANGED <<volume>>

\* 足够的数据到达
EnoughDataArrives ==
    /\ \/ (playback = "Buffering" /\ playback' = "Playing")
    /\ UNCHANGED <<volume>>

\* 网络变慢
TheNetworkSlows ==
    /\ \/ (playback = "Playing" /\ playback' = "Buffering")
    /\ UNCHANGED <<volume>>

\* 你按下暂停键
YouPressPause ==
    /\ \/ (playback = "Playing" /\ playback' = "Paused")
    /\ UNCHANGED <<volume>>

\* 有电话打进来
ACallComesIn ==
    /\ (playback \in {"Playing"} \/ volume \in {"Normal volume", "Loud"})
    /\ \/ (playback = "Playing" /\ playback' = "Paused")
       \/ (playback \notin {"Playing"} /\ UNCHANGED playback)
    /\ \/ (volume = "Normal volume" /\ volume' = "Muted")
       \/ (volume = "Loud" /\ volume' = "Muted")
       \/ (volume \notin {"Normal volume", "Loud"} /\ UNCHANGED volume)

\* 曲目结束
TheTrackEnds ==
    /\ (playback \in {"Playing"} \/ volume \in {"Loud"})
    /\ \/ (playback = "Playing" /\ playback' = "Stopped")
       \/ (playback \notin {"Playing"} /\ UNCHANGED playback)
    /\ \/ (volume = "Loud" /\ volume' = "Normal volume")
       \/ (volume \notin {"Loud"} /\ UNCHANGED volume)

\* 你按停止键
YouPressStop ==
    /\ (playback \in {"Playing", "Paused", "Buffering"} \/ volume \in {"Loud"})
    /\ \/ (playback = "Playing" /\ playback' = "Stopped")
       \/ (playback = "Paused" /\ playback' = "Stopped")
       \/ (playback = "Buffering" /\ playback' = "Stopped")
       \/ (playback \notin {"Playing", "Paused", "Buffering"} /\ UNCHANGED playback)
    /\ \/ (volume = "Loud" /\ volume' = "Normal volume")
       \/ (volume \notin {"Loud"} /\ UNCHANGED volume)

\* 你把它调大
YouTurnItUp ==
    /\ \/ (volume = "Normal volume" /\ volume' = "Loud")
    /\ UNCHANGED <<playback>>

\* 你调低音量
YouTurnItDown ==
    /\ \/ (volume = "Loud" /\ volume' = "Normal volume")
    /\ UNCHANGED <<playback>>

\* 你按下静音键
YouPressMute ==
    /\ \/ (volume = "Normal volume" /\ volume' = "Muted")
       \/ (volume = "Loud" /\ volume' = "Muted")
       \/ (volume = "Muted" /\ volume' = "Normal volume")
    /\ UNCHANGED <<playback>>

\* 通话结束
TheCallEnds ==
    /\ \/ (volume = "Muted" /\ volume' = "Normal volume")
    /\ UNCHANGED <<playback>>

Next == YouPressPlay \/ EnoughDataArrives \/ TheNetworkSlows \/ YouPressPause \/ ACallComesIn \/ TheTrackEnds \/ YouPressStop \/ YouTurnItUp \/ YouTurnItDown \/ YouPressMute \/ TheCallEnds

Spec == Init /\ [][Next]_vars

\* 播放器最终停止。
EventuallyStops == <>(playback = "Stopped")

\* 当没有播放任何内容时，音量永远不会高于安全水平。
LoudWhenStopped == ~(playback = "Stopped" /\ volume = "Loud")

====
\* MediaPlayerProps 测试规格：供状态图或证明分析工具验证对应场景。
