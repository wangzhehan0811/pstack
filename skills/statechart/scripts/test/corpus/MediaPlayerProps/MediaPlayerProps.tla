---- MODULE MediaPlayerProps ----
EXTENDS MediaPlayer
EventuallyPlays == <>(playback = "Playing")
QuietWhenStopped == []LoudWhenStopped
StaysTyped == []TypeOK
====
\* MediaPlayerProps 测试规格：供状态图或证明分析工具验证对应场景。
