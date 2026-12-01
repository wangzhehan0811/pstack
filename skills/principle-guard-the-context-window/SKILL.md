---
name: principle-guard-the-context-window
description: "上下文因大段输出、长文件、重复读取或并行任务规划而趋满时使用。将大批量工作交给子代理，主对话保留摘要而不是原始数据。"
disable-model-invocation: true
---

<a id="guard-the-context-window"></a>
# 控制上下文占用

**原因：** 上下文溢出会降低推理质量、造成压缩后的信息失真，并阻碍进度。

**做法：**
- **确定各阶段规模并限制范围。** 限制每阶段的文件数，设定交互轮次预算，并计入执行机制本身的开销。
