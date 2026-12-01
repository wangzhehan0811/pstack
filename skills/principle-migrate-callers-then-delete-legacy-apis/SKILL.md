---
name: principle-migrate-callers-then-delete-legacy-apis
description: "引入新的内部 API 而旧调用方仍存在时使用。在同一轮变更中迁移调用方并删除旧 API，避免保留兼容层。"
disable-model-invocation: true
---

<a id="migrate-callers-then-delete-legacy-apis"></a>
# 先迁移调用方，再删除旧接口

- 更新测试以验证新约定，删除仅用于保护重构前实现细节的测试。

**适用条件：**
- 没有外部用户依赖向后兼容。
- 项目能够协调处理破坏性变更。
- 新 API 属于简化或重构工作的一部分。
