<a id="customaxiommain"></a>
# CustomAxiom.main

审计结果： 1 条未经证实的路径。

文件：`CustomAxiom.lean` · 模块：`CustomAxiom` · Lean：`v4.34.1`
引理：3 个中的 3 个 · 证明块：1 个中的 1 个。

<a id="doubt-paths"></a>
## 信任风险路径
1. 自定义公理 CustomAxiom.oracle：CustomAxiom.main -> CustomAxiom.helper -> CustomAxiom.oracle

<a id="axioms"></a>
## 公理
- `CustomAxiom.oracle`（自定义公理）

<a id="goals"></a>
## 证明目标
- **根**（restsOn，分配，证明）
  `n : Nat`
  `⊢ n = n`
  证明策略：`exact helper n`

<a id="lemmas"></a>
## 引理
- `CustomAxiom.main`（定理，CustomAxiom：7）
  `∀ (n : Nat), n = n`
- `CustomAxiom.helper`（定理，CustomAxiom：5）
  `∀ (n : Nat), n = n`
- `CustomAxiom.oracle`（公理、自定义公理：3）
  `∀ (n : Nat), n = n`
