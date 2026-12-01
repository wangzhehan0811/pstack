<a id="errortacticmain"></a>
# ErrorTactic.main

审计发现：2 条未完成证明的路径；存在失败步骤。

文件：`ErrorTactic.lean` · 模块：`ErrorTactic` · Lean: `v4.34.1`
引理：共 1 个，绘制 1 个 · 证明块：共 3 个，绘制 3 个。

<a id="doubt-paths"></a>
## 信任风险路径
1. 失败步骤位于 ErrorTactic.main (5:9): ErrorTactic.main
2. 失败步骤位于 ErrorTactic.main (6:10): ErrorTactic.main

<a id="axioms"></a>
## 公理
- `sorryAx` (unproven gap (sorry))

<a id="goals"></a>
## 证明目标
- **root** (依赖未验证环节, 已赋值, 证明)
  `b : Bool`
  `n : Nat`
  `⊢ n + 1 = 0`
  证明策略：`cases b with`
- **root.0 (When true)** (错误, 已赋值, 错误)
  `n : Nat`
  `⊢ n + 1 = 0`
  失败步骤：`rfl`
- **root.1 (When false)** (错误, 已赋值, 错误)
  `n : Nat`
  `⊢ n + 1 = 0`
  证明策略：`omega`
  失败步骤：`omega`

<a id="lemmas"></a>
## 引理
- `ErrorTactic.main` (定理, ErrorTactic:3)
  `∀ (b : Bool) (n : Nat), n + 1 = 0`

<a id="messages"></a>
## 诊断消息

以下保留检查器原始诊断，便于定位错误：

```text
- error at 5:12: Tactic `rfl` failed: The left-hand side
  n + 1
is not definitionally equal to the right-hand side
  0

case true
n : Nat
⊢ n + 1 = 0
- error at 6:13: omega could not prove the goal:
a possible counterexample may satisfy the constraints
  a ≥ 0
where
 a := ↑n
```
