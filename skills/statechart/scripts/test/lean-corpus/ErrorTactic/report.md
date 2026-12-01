<a id="errortacticmain"></a>
# ErrorTactic.main

审计结果：2条未经证实的路径，失败的步骤。

文件：`ErrorTactic.lean` · 模块：`ErrorTactic` · Lean：`v4.34.1`
引理：1 个中的 1 个 · 证明块：3 个中的 3 个。

<a id="doubt-paths"></a>
## 信任风险路径
1. ErrorTactic.main (5:9) 中的失败步骤：ErrorTactic.main
2. ErrorTactic.main (6:10) 中的失败步骤：ErrorTactic.main

<a id="axioms"></a>
## 公理
- `sorryAx`（未证明的差距（抱歉））

<a id="goals"></a>
## 证明目标
- **根**（restsOn，分配，证明）
  `b : Bool`
  `n : Nat`
  `⊢ n + 1 = 0`
  证明策略：`cases b with`
- **root.0（当为真时）**（错误、已分配、错误）
  `n : Nat`
  `⊢ n + 1 = 0`
  失败步骤：`rfl`
- **root.1（假时）**（错误、已分配、错误）
  `n : Nat`
  `⊢ n + 1 = 0`
  证明策略：`omega`
  失败步骤：`omega`

<a id="lemmas"></a>
## 引理
- `ErrorTactic.main`（定理，ErrorTactic:3）
  `∀ (b : Bool) (n : Nat), n + 1 = 0`

<a id="messages"></a>
## 消息
- 5:12 处错误：战术 `rfl` 失败：左侧
  n + 1
定义上不等于右侧
  0

case true
n : 纳特
⊢ n + 1 = 0
- 6:13 错误：omega 无法证明目标：
某个可能的反例也许满足这些约束
  a ≥ 0
where
 a := ↑n
