<a id="typescript-patterns"></a>
# TypeScript 模式

`SKILL.md` 中每个规则的代码示例。基本原则与语言无关。请参阅**类型系统规则**和**边界规则**原则技能。

<a id="branded-types"></a>
## 品牌类型（语义标记类型）

为基础类型增加语义标记，避免混用含义不同的值。在系统边界校验一次，下游代码即可信任该类型。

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
  /* 输入已通过校验，可直接信任。 */
}
```

匹配 `readonly __brand: 'X'` 形状。不要发明新的约定。

<a id="discriminated-unions"></a>
## 可辨识联合类型

用字面量判别字段区分不同变体。各变体使用同一个字段名，并为该字段设置唯一的值，使非法组合无法被类型表示。

```ts
// 不推荐：布尔值与可选字段的组合允许相互矛盾的状态。
type DiffState = { loading: boolean; diff?: GitDiff; error?: string };

// 推荐：类型只能表达合法状态。
type DiffState =
  | { kind: "loading" }
  | { kind: "ready"; diff: GitDiff }
  | { kind: "error"; error: string };
```

选择一个判别名称（`kind`、`type`、`tag`）并坚持使用。

<a id="constructive-modeling"></a>
## 构造式建模

从合法组成部分构造类型，而不是依靠运行时检查限制过于宽泛的类型。

非空，通过可变参数元组：

```ts
type NonEmpty<T> = [T, ...T[]];

// 不推荐：使用 T[] 会迫使每个调用方重复检查长度。
function pickWinner(entries: string[]): string {
  if (entries.length === 0) throw new Error("no entries");
  return entries[Math.floor(Math.random() * entries.length)];
}

// 推荐：该类型无法表示空数组。
function pickWinner(entries: NonEmpty<string>): string {
  return entries[Math.floor(Math.random() * entries.length)];
}
```

在接收普通 `T[]` 的边界处，用类型守卫收窄一次，让非空这一事实通过类型继续传递：

```ts
const isNonEmpty = <T>(arr: T[]): arr is NonEmpty<T> => arr.length > 0;
```

偶数长度，成对：

```ts
type Pairs<T> = [T, T][];
```

时间范围，作为开始加上持续时间：

```ts
// 不推荐：只能依靠注释约定起止顺序。
type TimeRange = { start: Date; end: Date }; // start <= end

// 推荐：用起点和时长表达范围，需要时再计算终点。
type TimeRange = { start: Date; durationMs: number };
```

默认将 `durationMs` 保持为普通数字。只有原始数字可能被误传到需要时长的位置时，才按品牌类型规则添加语义标记，不要机械地给所有数字加标记。选择能避免非法状态的表示，再提供所需的读取方式，例如 `pairs.flat()` 或 `rangeEnd()` 辅助函数。

<a id="simplest-total-type"></a>
## 选择能完整处理输入的最简单类型

不要一律收紧类型。若操作已对所有输入定义了结果，就保留 `T[]`：

```ts
const sum = (xs: number[]) => xs.reduce((a, b) => a + b, 0); // 空数组的结果为 0，行为已完整定义。
```

只有宽泛类型迫使调用处隐瞒风险时，才收紧类型。典型信号包括 `!`、`arr[0] as T`，以及声称“永远不应该发生”却仍然抛出的异常：

```ts
// 不推荐：用断言绕过输入为空时的类型检查。
function newestSession(sessions: Session[]): Session {
  return sessions.at(0)!;
}

// 推荐：收紧输入类型，消除非空断言。
function newestSession(sessions: NonEmpty<Session>): Session {
  return sessions[0];
}
```

将返回类型放宽为 `Session | undefined`，也是一种能完整处理所有输入的函数签名。

<a id="unknown-over-any"></a>
## 优先使用 `unknown`，避免 `any`

外部数据一律视为 `unknown`，使用前先校验并收窄类型。

```ts
// 不推荐：
function handle(input: any) {
  return input.foo.bar;
}

// 推荐：
function handle(input: unknown) {
  if (typeof input === "object" && input !== null && "foo" in input) {
    // 类型已收窄，编译器可以检查属性访问。
  }
}
```

外部源包括RPC有效负载、`JSON.parse`、`postMessage`、IPC、文件内容、环境变量、数据库结果。

<a id="schemas-before-hand-rolled-guards"></a>
## 优先使用 Schema，避免手写类型守卫

为外部数据逐字段编写类型守卫前，先查找仓库已有的运行时 Schema 库和定义。让同一份 Schema 负责校验，并从中推导 TypeScript 类型，避免重复维护可能逐渐不一致的 Schema、接口和守卫。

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

若校验失败属于预期分支，使用 `safeParse`。仓库使用其他 Schema 库时，采用对应的类型推导工具。不要为了一个类型守卫引入新的 Schema 依赖，优先复用代码库已有的方案。

<a id="no-as-casts"></a>
## 避免未经校验的 `as` 类型断言

每个 `as` 都可能掩盖运行时错误。只有相关类型假设已得到验证后，才使用类型断言。

```ts
import { z } from "zod";

// 不推荐：
const user = data as User;

// 不推荐：
function isUser(data: unknown): data is User {
  return typeof data === "object" && data !== null && "id" in data;
}

// 推荐：
const userSchema = z.object({ id: z.string(), name: z.string() });
type User = z.infer<typeof userSchema>;

function parseUser(data: unknown): User {
  return userSchema.parse(data);
}
```

若类型定义已经存在，就用待验证的目标类型约束校验器。这样，校验器漏验字段时编译器就会报错。删掉下例对象中的 `name` 后，赋值将无法通过编译。

```ts
type User = { id: string; name: string };

const userSchema: z.ZodType<User> = z.object({ id: z.string(), name: z.string() });
```

当从现有代码中重构 `as` 时，请确定 TypeScript 无法推断的原因：

- 缺少判别字段：补充字段，改用可辨识联合类型。
- 来源类型过宽，例如 `Record<string, unknown>`：收窄来源类型。
- 边界缺乏类型：使用负责该数据结构的 Schema 解析；只有尚无 Schema 时才新增。
- 类型系统确实无法表达：考虑品牌类型或 `satisfies`。

<a id="narrowing-hierarchy"></a>
## 类型收窄的优先顺序

从最佳手段到最后手段：

1. **对可辨识联合类型使用 switch 或 if。** 编译器自动收窄类型。
2. **`in` 运算符。** `"key" in obj` 将类型收窄到包含该键的变体。
3. **`typeof` / `instanceof`。** 对于基元和类实例。
4. **用户定义的类型守卫。** 当上述还不够时。
5. **`as` 类型断言。** 仅在验证后。

```ts
function area(s: Shape): number {
  if ("radius" in s) return Math.PI * s.radius ** 2; // 已收窄为圆形。
  return s.width * s.height; // 已收窄为矩形。
}
```

<a id="type-guards"></a>
## 类型守卫

类型守卫必须实际验证其声明的条件。不可靠的类型守卫比 `as` 更危险。

```ts
function isCircle(s: Shape): s is Shape & { kind: "circle" } {
  return s.kind === "circle";
}
```

尽可能利用判别字段收窄类型。

<a id="exhaustiveness"></a>
## 穷尽性检查

在默认分支中，将待穷尽的值赋给 `never` 类型的局部变量。

```ts
// 返回值的 switch 分支。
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

// 无返回值的 switch 分支。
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

需要返回值的 switch 使用 return 形式；仅执行语句的 switch 使用 void 形式。

<a id="satisfies-over-as"></a>
## 优先使用 `satisfies`，避免 `as`

`satisfies` 在校验结构的同时保留字面量类型。

```ts
// 不推荐：扩大类型范围，丢失字面量类型。
const config = { theme: "dark", cols: 3 } as Config;

// 推荐：校验结构的同时保留字面量类型。
const config = { theme: "dark", cols: 3 } satisfies Config;
// config.theme 保持字面量类型 "dark"，不会扩大为 string。
```

<a id="boundary-validation"></a>
## 边界校验

在数据跨越系统边界时校验一次，内部代码信任类型。参见**边界规范**原则技能。

- **传输格式**（如 Protobuf、JSON-RPC）：解析时使用 `ignoreUnknownFields`，避免向前兼容的新增字段破坏旧客户端。
- **持久化 JSON：** 为存储内容记录版本，并用 try/catch 处理解析失败。
- **不要在调用链深处重新验证**。

<a id="schema-derived-types"></a>
## 从 Schema 推导类型

当 `.proto`、OpenAPI 规范、GraphQL 架构或数据库迁移已定义形状时，从生成的类型派生而不是复制它们。

```ts
// 不推荐：重复维护结构，Schema 变更时容易不一致。
type CheckSummary = {
  totalCount: number;
  checks: { name: string; status: string }[];
};
function renderChecks(s: CheckSummary) {
  /* ... */
}

// 推荐：从生成的 Schema 类型中派生。
import type { ChecksMessage } from "<generated module>";
function renderChecks(s: Pick<ChecksMessage, "totalCount" | "checks">) {
  /* ... */
}
```

定义新接口前，先考虑用 `Pick`、`Omit`、`Parameters`、`ReturnType`、`Awaited`、`typeof` 从已有类型中派生。

<a id="object-args"></a>
## 对象形式的参数

```ts
// 不推荐：交换两个参数后仍可能通过编译。
openFile(uri, {
  startLineNumber: 10,
  startColumn: 1,
  endLineNumber: 10,
  endColumn: 1,
});

// 推荐：不依赖参数顺序，并通过字段名说明含义。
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

对于每帧渲染、分词器、解析器或其他对象分配成本显著的紧密循环，不强制采用对象参数。
