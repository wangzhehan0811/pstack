---
name: principle-type-system-discipline
description: "设计类型、评审函数签名或使用静态类型语言编程时使用。让非法状态无法表示，为基础类型增加语义标记，在边界解析外部数据，穷尽所有变体，并从权威 Schema 派生类型。"
disable-model-invocation: true
---

<a id="type-system-discipline"></a>
# 类型系统规范

让编译器拒绝不可能的状态、含义不匹配的基础类型，以及遗漏处理的变体。

- **为基础类型增加语义标记。** 两个参数使用同一种基础类型却含义不同时，应各自定义类型，并在创建时校验一次。
- **外部数据在解析前不具备可信类型。** JSON、RPC 数据、CLI 参数、配置、环境变量和数据库行，都应在边界经过解析函数，得到有类型的领域模型。
- **从权威 Schema 派生类型。** 数据形状已有 Schema 文件定义时，应从中派生类型，不手工维护另一套平行定义。

TypeScript 语法参见 **typescript-best-practices** 技能。
