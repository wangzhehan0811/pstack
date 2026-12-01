---
name: principle-laziness-protocol
description: "重构、评估差异规模，或准备增加抽象、层次和逐层参数传递时使用。优先删除冗余，用能解决问题的最小改动完成任务。"
disable-model-invocation: true
---

<a id="laziness-protocol"></a>
# 精简协议

- **集中决策。** 不要在多处重复同一个判断。使用唯一的权威来源作出决策，再用简单标志传递结果。
- **缩小差异。** 采用能解决问题的最小改动。少量代码优于看似“优雅”的样板代码。
