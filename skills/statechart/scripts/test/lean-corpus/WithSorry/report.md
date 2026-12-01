<a id="withsorrymain"></a>
# WithSorry.main

审计结果：2 条未经证实的路径。

文件：`WithSorry.lean` · 模块：`WithSorry` · Lean：`v4.34.1`
引理：2 个中的 2 个 · 证明块：3 个中的 3 个。

<a id="doubt-paths"></a>
## 信任风险路径
1. WithSorry.main (12:4) 中未经证实的差距（抱歉）：WithSorry.main
2. WithSorry.bad_helper (5:2) 中未经证实的差距（抱歉）：WithSorry.main -> WithSorry.bad_helper

<a id="axioms"></a>
## 公理
- `sorryAx`（未证明的差距（抱歉））

<a id="goals"></a>
## 证明目标
- **根**（通过、已赋值、证明）
  `b : Bool`
  `n : Nat`
  `⊢ n + 1 > 0`
  证明策略：`cases b with`
- **root.0（当为真时）**（restsOn，分配，证明）
  `n : Nat`
  `⊢ n + 1 > 0`
  证明策略：`exact bad_helper n`
- **root.1（假时）**（抱歉，已分配，抱歉）
  `n : Nat`
  `⊢ n + 1 > 0`
  证明策略：`sorry`

<a id="lemmas"></a>
## 引理
- `WithSorry.main`（定理，WithSorry:7）
  `∀ (b : Bool) (n : Nat), n + 1 > 0`
- `WithSorry.bad_helper`（定理，WithSorry:4） — 未完成的辅助引理。
  `∀ (n : Nat), n + 1 > 0`

<a id="messages"></a>
## 消息
- 7:8 警告：声明使用 `sorry`
