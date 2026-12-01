---
name: principle-type-system-discipline
description: "在设计类型、检查函数签名或使用任何静态类型语言编写代码时应用。使非法状态无法表示，为基础类型增加语义标记，在边界处解析外部数据，耗尽变体，从权威 Schema中派生。"
disable-model-invocation: true
---

<a id="type-system-discipline"></a>
# 类型系统规范

让编译器拒绝不可能的状态、不匹配的原语和未处理的变体。

- **带语义标记的基础类型。** 如果两个参数共享一个基元类型但含义不同，则为每个参数指定自己的类型。创建时验证一次。
- **外部数据在解析之前是无类型的。** JSON、RPC 有效负载、CLI 参数、配置、环境变量和数据库行在返回类型化模型的边界处通过解析函数。
- **从权威 Schema派生类型。** 当模式文件拥有一个形状时，可以从中派生类型，而不是手工维护并行类型。

对于 TypeScript 语法，请参阅 **typescript-best-practices** 技能。
