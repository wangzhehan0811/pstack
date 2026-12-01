---
name: principle-separate-before-serializing-shared-state
description: "当并发参与者可能写入同一文件、分支、键或状态对象时应用。先消除共享；仅当一个共享写入器是真正的不变量时才进行结构序列化。"
disable-model-invocation: true
---

<a id="separate-before-serializing-shared-state"></a>
# 先隔离，再串行化共享状态

当并发参与者可能写入相同的文件、分支、密钥或对象时，首先询问他们是否需要一个共享对象或正在发布独立的事实。默认为每个参与者提供自己的文件、密钥、分支或状态目录，并且仅在读取状态的位置进行合并。两个工人将自己的字段写入一个 `state.json` 仍然是共享突变。

仅当一个共享写入目标是真正的不变量时，才在结构上序列化访问（锁定文件、单个写入器、顺序阶段、比较和交换）。指令不是并发控制，“我们需要锁”是首先要检查的气味。
