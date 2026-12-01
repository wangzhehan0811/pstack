---
name: principle-guard-the-context-window
description: "当上下文填满时应用：大输出、长文件、重复读取、并行分派计划。将批量路由至子代理；在主线程中保留摘要，而不是原始有效负载。"
disable-model-invocation: true
---

<a id="guard-the-context-window"></a>
# 控制上下文占用

**原因：** 上下文溢出会降低推理质量、产生压缩伪影并停止进度。

**图案：**
- **确定阶段大小和上限范围。**限制每个阶段的文件，设置轮次预算，考虑机制成本。
