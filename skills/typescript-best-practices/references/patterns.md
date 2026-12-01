<a id="typescript-patterns"></a>
# TypeScript 模式

`SKILL.md` 中每个规则的代码示例。基本原则与语言无关。请参阅**类型系统规则**和**边界规则**原则技能。

<a id="branded-types"></a>
## 品牌类型

品牌基元，因此它们不会混淆。在边界处验证一次。下游代码信任该类型。

```ts
type AgentId = string & { readonly __brand: "AgentId" };

function isAgentId(input: string): input is AgentId {
  return isUUID(input);
}

function parseAgentId(input: string): AgentId {
  if (!isAgentId(input)) throw new Error(`Invalid agent id: ${input}`);
  return input;
}

function focusAgent(id: AgentId): void {
  /* input is trusted */
}
```

匹配 `readonly __brand: 'X'` 形状。不要发明新的约定。

<a id="discriminated-unions"></a>
## 受歧视的工会

具有字面判别式的模型变体。每个变体共享字段名称，并且每个变体的值都是唯一的，因此无法表示不可能的组合。

```ts
// Don't. Boolean + optionals lets contradictory states exist.
type DiffState = { loading: boolean; diff?: GitDiff; error?: string };

// Do. Only valid states exist.
type DiffState =
  | { kind: "loading" }
  | { kind: "ready"; diff: GitDiff }
  | { kind: "error"; error: string };
```

选择一个判别名称（`kind`、`type`、`tag`）并坚持使用。

<a id="constructive-modeling"></a>
## 建设性建模

从所有合法的部分构建类型，而不是通过运行时检查限制松散类型。

非空，通过可变参数元组：

```ts
type NonEmpty<T> = [T, ...T[]];

// Don't: T[] plus a length check every caller must repeat
function pickWinner(entries: string[]): string {
  if (entries.length === 0) throw new Error("no entries");
  return entries[Math.floor(Math.random() * entries.length)];
}

// Do: an empty value of the type can't exist
function pickWinner(entries: NonEmpty<string>): string {
  return entries[Math.floor(Math.random() * entries.length)];
}
```

普通`T[]`到达的地方，用守卫缩小一次。事实以这样的形式传播：

```ts
const isNonEmpty = <T>(arr: T[]): arr is NonEmpty<T> => arr.length > 0;
```

偶数长度，成对：

```ts
type Pairs<T> = [T, T][];
```

时间范围，作为开始加上持续时间：

```ts
// Don't: a comment holds the invariant
type TimeRange = { start: Date; end: Date }; // start <= end

// Do: a negative range can't be written; derive end when needed
type TimeRange = { start: Date; durationMs: number };
```

将 `durationMs` 保留为普通数字。仅当原始数字可以在预期持续时间时传递（而不是通过反射）时，才对其进行标记（根据标记类型）。选择使不良状态不可构造的表示，然后在顶部公开您需要的读数（`pairs.flat()`，`rangeEnd()` 帮助器）。

<a id="simplest-total-type"></a>
## 最简单的总型

不要强化一切。每次操作完成后保留 `T[]`：

```ts
const sum = (xs: number[]) => xs.reduce((a, b) => a + b, 0); // [] is 0, fine
```

当松散型迫使其在使用现场躺下时加强。告诉是 `!`、`arr[0] as T` 和“永远不应该发生”的抛出：

```ts
// Don't: partiality smuggled past the compiler
function newestSession(sessions: Session[]): Session {
  return sessions.at(0)!;
}

// Do: strengthen the input; the assertion disappears
function newestSession(sessions: NonEmpty<Session>): Session {
  return sessions[0];
}
```

将结果弱化为`Session | undefined`就是另一个总签名。

<a id="unknown-over-any"></a>
## `unknown` 超过 `any`

外部数据始终为 `unknown`。使用前缩小。

```ts
// Don't
function handle(input: any) {
  return input.foo.bar;
}

// Do
function handle(input: unknown) {
  if (typeof input === "object" && input !== null && "foo" in input) {
    // narrowed; compiler verifies access
  }
}
```

外部源包括RPC有效负载、`JSON.parse`、`postMessage`、IPC、文件内容、环境变量、数据库结果。

<a id="schemas-before-hand-rolled-guards"></a>
## 手卷防护之前的架构

在为外部数据编写逐个属性的类型守卫之前，请查找存储库的运行时模式库和现有模式。让一个模式拥有验证并从中派生 TypeScript 类型。不要维护可能会分散的架构、重复的接口和防护。

```ts
import { z } from "zod";

const UserSchema = z.object({
  id: z.string().uuid(),
  role: z.enum(["admin", "member"]),
});

type User = z.infer<typeof UserSchema>;

function parseUser(input: unknown): User {
  return UserSchema.parse(input);
}
```

当失败是预期分支时，请使用 `safeParse`。当存储库使用另一个模式库时，使用等效的推理助手。不要为一个防护添加新的架构依赖项。该规则更喜欢代码库已经信任的模式系统。

<a id="no-as-casts"></a>
## 没有 `as` 类型断言表

每个 `as` 都是潜在的运行时崩溃。仅在类型系统验证声明后才进行转换。

```ts
import { z } from "zod";

// Don't
const user = data as User;

// Don't
function isUser(data: unknown): data is User {
  return typeof data === "object" && data !== null && "id" in data;
}

// Do
const userSchema = z.object({ id: z.string(), name: z.string() });
type User = z.infer<typeof userSchema>;

function parseUser(data: unknown): User {
  return userSchema.parse(data);
}
```

当类型首先出现时，用它证明的类型来注释验证器。然后，编译器会拒绝证明小于该类型的验证器。从下面的对象中删除 `name` ，赋值将无法编译。

```ts
type User = { id: string; name: string };

const userSchema: z.ZodType<User> = z.object({ id: z.string(), name: z.string() });
```

当从现有代码中重构 `as` 时，请确定 TypeScript 无法推断的原因：

- 缺少判别式：添加一个判别式，切换到判别式并集。
- 过宽的源类型（e.g.`Record<string, unknown>`）：缩小它。
- 无类型边界：使用拥有形状的模式进行解析。仅在不存在架构的情况下添加架构。
- 实在难以形容：使用品牌类型或`satisfies`。

<a id="narrowing-hierarchy"></a>
## 类型收窄的优先顺序

从最佳手段到最后手段：

1. **可区分联合开关/if。**编译器自动缩小范围。
2. **`in` 运算符。** `"key" in obj` 缩小到包含该密钥的变体。
3. **`typeof` / `instanceof`。** 对于基元和类实例。
4. **用户定义的类型守卫。** 当上述还不够时。
5. **`as` 类型断言。** 仅在验证后。

```ts
function area(s: Shape): number {
  if ("radius" in s) return Math.PI * s.radius ** 2; // narrowed to circle
  return s.width * s.height; // narrowed to rect
}
```

<a id="type-guards"></a>
## 类型守卫

警卫必须实际核实该声明。说谎的守卫比`as`还要糟糕。

```ts
function isCircle(s: Shape): s is Shape & { kind: "circle" } {
  return s.kind === "circle";
}
```

尽可能选择判别式缩小范围。

<a id="exhaustiveness"></a>
## 穷尽性检查

在默认臂中，将判别式分配给 `never` 类型的局部变量。

```ts
// Value-returning switch
function area(s: Shape): number {
  switch (s.kind) {
    case "circle":
      return Math.PI * s.radius ** 2;
    case "rect":
      return s.width * s.height;
    default: {
      const _exhaustive: never = s;
      return _exhaustive;
    }
  }
}

// Void switch
function handle(s: Shape): void {
  switch (s.kind) {
    case "circle":
      drawCircle(s);
      break;
    case "rect":
      drawRect(s);
      break;
    default: {
      const _exhaustive: never = s;
      void _exhaustive;
    }
  }
}
```

返回值开关中的返回样式，语句开关中的 void 样式。

<a id="satisfies-over-as"></a>
## `satisfies` 超过 `as`

`satisfies` 在不扩大文字类型的情况下进行验证。

```ts
// Don't. Widens, loses literal types.
const config = { theme: "dark", cols: 3 } as Config;

// Do. Validates AND preserves literal types.
const config = { theme: "dark", cols: 3 } satisfies Config;
// config.theme is "dark" (literal), not string
```

<a id="boundary-validation"></a>
## 边界校验

在数据交叉处验证一次。信任内部类型。请参阅**边界纪律**原则技能。

- **有线格式**（原型，JSON-RPC）：使用 `ignoreUnknownFields` 进行解析，因此向前兼容的更改不会破坏旧客户端。
- **保留 JSON：** 版本化 blob，并在解析周围使用 try/catch。
- **不要在调用链深处重新验证**。

<a id="schema-derived-types"></a>
## 从 Schema 推导类型

当 `.proto`、OpenAPI 规范、GraphQL 架构或数据库迁移已定义形状时，从生成的类型派生而不是复制它们。

```ts
// Don't. Duplicate shape, drifts when the schema changes.
type CheckSummary = {
  totalCount: number;
  checks: { name: string; status: string }[];
};
function renderChecks(s: CheckSummary) {
  /* ... */
}

// Do. Derive from the generated schema type.
import type { ChecksMessage } from "<generated module>";
function renderChecks(s: Pick<ChecksMessage, "totalCount" | "checks">) {
  /* ... */
}
```

在编写新接口之前，请先获取 `Pick`、`Omit`、`Parameters`、`ReturnType`、`Awaited`、`typeof`。

<a id="object-args"></a>
## 对象形式的参数

```ts
// Don't. Swap two args, still compiles.
openFile(uri, {
  startLineNumber: 10,
  startColumn: 1,
  endLineNumber: 10,
  endColumn: 1,
});

// Do. Order-independent, self-documenting.
openFile({
  uri,
  selection: {
    startLineNumber: 10,
    startColumn: 1,
    endLineNumber: 10,
    endColumn: 1,
  },
});
```

跳过热路径：每帧渲染、分词器、解析器、分配成本很重要的紧密循环中的任何内容。
