<a id="termmodemain"></a>
# TermMode.main

验证通过。证明已经闭合，最多只依赖标准公理（Classical.choice, Quot.sound, propext）。

文件：`TermMode.lean` · 模块：`TermMode` · Lean: `v4.34.1`
引理：共 2 个，绘制 2 个。

<a id="axioms"></a>
## 公理
- `Classical.choice` (标准公理)
- `Quot.sound` (标准公理)
- `propext` (标准公理)

<a id="lemmas"></a>
## 引理
- `TermMode.main` (定理, TermMode:7)
  `∀ (P : Prop), P ∨ ¬P`
- `TermMode.decidable_prop` (定理, TermMode:4)
  `∀ (P : Prop), P ∨ ¬P`
  库依赖：`Classical.em`
