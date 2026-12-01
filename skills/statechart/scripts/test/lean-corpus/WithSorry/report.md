<a id="withsorrymain"></a>
# WithSorry.main

审计发现：2 条未完成证明的路径。

文件：`WithSorry.lean` · 模块：`WithSorry` · Lean: `v4.34.1`
引理：共 2 个，绘制 2 个 · 证明块：共 3 个，绘制 3 个。

<a id="doubt-paths"></a>
## 信任风险路径
1. 未完成证明（sorry），位于 WithSorry.main (12:4): WithSorry.main
2. 未完成证明（sorry），位于 WithSorry.bad_helper (5:2): WithSorry.main -> WithSorry.bad_helper

<a id="axioms"></a>
## 公理
- `sorryAx` (unproven gap (sorry))

<a id="goals"></a>
## 证明目标
- **root** (通过, 已赋值, 证明)
  `b : Bool`
  `n : Nat`
  `⊢ n + 1 > 0`
  证明策略：`cases b with`
- **root.0 (When true)** (依赖未验证环节, 已赋值, 证明)
  `n : Nat`
  `⊢ n + 1 > 0`
  证明策略：`exact bad_helper n`
- **root.1 (When false)** (未完成, 已赋值, 未完成)
  `n : Nat`
  `⊢ n + 1 > 0`
  证明策略：`sorry`

<a id="lemmas"></a>
## 引理
- `WithSorry.main` (定理, WithSorry:7)
  `∀ (b : Bool) (n : Nat), n + 1 > 0`
- `WithSorry.bad_helper` (定理, WithSorry:4) — 尚未完成证明的辅助引理。
  `∀ (n : Nat), n + 1 > 0`

<a id="messages"></a>
## 诊断消息

以下保留检查器原始诊断，便于定位错误：

```text
- warning at 7:8: declaration uses `sorry`
```
