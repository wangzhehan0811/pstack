---
name: principle-laziness-protocol
description: "在重构、评估差异大小或试图添加抽象、层或信号线程时应用。偏向于删除和解决问题的最小改变。"
disable-model-invocation: true
---

<a id="laziness-protocol"></a>
# 精简协议

- **整合决策。** 不要在多个地方重复相同的选择。将其放在一个事实来源后面，并将结果作为一个简单的标志传递。
- **最小化差异。**做出解决问题的最小改变。更少的行数胜过“优雅”的样板。
