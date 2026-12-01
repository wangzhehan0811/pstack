---
name: typescript-best-practices
description: "TypeScript 最佳实践。在读取或编辑任何 .ts 或 .tsx 文件时使用。"
paths: ["**/*.ts", "**/*.tsx"]
disable-model-invocation: true
---

<a id="typescript-best-practices"></a>
# TypeScript 最佳实践

首先应用**类型系统规则**原则技能。

| 规则 | 总结 |
|---|---|
| 可辨识联合类型 | 用 `kind` 字面量字段区分变体，使非法状态无法表示；避免堆砌可选字段。 |
| 品牌类型 | 为基础类型添加 `& { readonly __brand: "X" }` 语义标记，防止误用。在边界处校验一次，通过类型守卫（`input is AgentId`）建立类型，不靠 `as`。 |
| 构造式建模 | 让结构本身避免非法值：`[T, ...T[]]` 表示非空，`[T, T][]` 表示偶数长度，`start` 加 `duration` 表示范围；避免只靠运行时守卫或期望细化类型解决问题。 |
| 最简单且能完整处理输入的类型 | 若操作已覆盖所有输入，就保留 `T[]`。只有宽泛类型迫使调用方使用 `!` 或抛出“不可能发生”的异常时，才收紧到 `NonEmpty<T>`。 |
| `unknown` 优于 `any` | 外部数据视为 `unknown`。 |
| Schema 优先于手写守卫 | 逐字段编写守卫前，先复用仓库的运行时 Schema 库，并从 Schema 推导类型，例如 `z.infer`。 |
| 避免未经校验的 `as` | 每个 `as` 都可能掩盖运行时错误，仅在校验后使用。 |
| 类型收窄的优先顺序 | 判别字段分支 > `in` 运算符 > `typeof`/`instanceof` > 自定义类型守卫 > `as`。 |
| 类型守卫 | 必须实际验证声明的条件。不可靠的守卫比 `as` 更危险，因为错误被看似安全的名称掩盖。使用 `isX` 或 `hasX` 命名。 |
| 穷尽性检查 | 在默认分支中使用 `const _exhaustive: never = x;`，新增变体时编译器就会报错。 |
| `satisfies` 优于 `as` | 校验值的结构，同时保留字面量类型。 |
| 边界校验 | 在数据跨越边界时解析为有明确名称的领域类型。`Record<string, unknown>` 不应越过解析边界，内部代码信任类型。参见**边界规范**原则技能。 |
| 从 Schema 派生类型 | 定义新接口前，先考虑 `Pick`/`Omit`/`Parameters`/`ReturnType`/`Awaited`/`typeof`。 |
| 对象参数 | 用具名对象替代位置参数，使参数含义清晰；每帧渲染、分词器和解析器等热路径可例外。 |
| 真实测试 | 能实际运行的部分就不要模拟。优先使用框架提供的真实测试能力，并检查资源泄漏与释放，在运行中的构建里验证 UI。仅模拟本地无法运行的部分。 |
| 结构化遥测 | 使用包含足够上下文的结构化日志，支持按标识追踪调试。交付代码中不保留 `console.log`。 |

示例：`references/patterns.md`。
