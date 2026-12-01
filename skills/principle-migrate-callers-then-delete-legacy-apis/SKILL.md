---
name: principle-migrate-callers-then-delete-legacy-apis
description: "当引入新的内部 API 而旧的呼叫者仍然存在时适用。迁移调用者并删除同一轮 中的旧 API，而不是保留兼容性层。"
disable-model-invocation: true
---

<a id="migrate-callers-then-delete-legacy-apis"></a>
# 先迁移调用方，再删除旧接口

- 更新测试以断言新契约，并删除仅保护重构前实现细节的测试

**当适用时：**
- 没有外部用户依赖于向后兼容性
- 该项目可以吸收协调的突破性变化
- 新的 API 是简化或重构计划的一部分
