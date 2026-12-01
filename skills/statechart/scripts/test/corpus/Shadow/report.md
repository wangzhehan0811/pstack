<a id="shadow"></a>
# Shadow

TLC 探索到 4 个状态、3 次转移；图中绘制了 4 个状态和 3 条箭头。

<a id="rules-that-hold"></a>
## 通过检查的规则
`Shadow`、`Shade`、`Hold`
`Shade` 不包含 []、<> 或 ~>，因此 TLC 只在初始状态检查它。若要检查每个状态，应将它列为 INVARIANT。
`Hold` 不包含 []、<> 或 ~>，因此 TLC 只在初始状态检查它。若要检查每个状态，应将它列为 INVARIANT。
