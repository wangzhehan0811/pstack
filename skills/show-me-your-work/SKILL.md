---
name: show-me-your-work
description: "为长时间运行或无人值守的工作保留可审查的决策跟踪：TSV 日志，每个决策一行（内容、原因、证据、结果）。默认本地；当审阅者需要线索来信任结果时提交它。用于/show-me-your-work、自主或多阶段运行，或在离开后进行人工审查。"
disable-model-invocation: true
---

<a id="show-me-your-work"></a>
# 给我看看你的作品

保留一份规范日志。

<a id="the-format"></a>
## 格式

单个 TSV 文件，每个决策一行。细胞保持单行。证据是指针，而不是文字表达。

复制 `references/decision-log-template.tsv`（标题行）以启动干净日志。栏目：

- **ts.** ISO8601 时间戳。
- **阶段。** 阶段或工作流。
- **决定。** 选择或做什么，一行。
- **为什么。** 用简单的语言解释原因。如果有原则驱动它，请直白地说出来，而不是用行话标签。
- **证据。** 证明这一点的链接或路径：提交 SHA、PR 编号、`file:line` 或产物、跟踪或屏幕截图路径。从来没有一个段落。
- **结果。** 结果或谓词状态：`tests green`、`reverted`、`pixel-diff 0`、`INCONCLUSIVE`、`open`。

举个例子，简单易懂，审稿人一看就懂。

```
ts	phase	decision	why	evidence	result
2026-05-24T09:02:00Z	frame	counted the work first, about 100 components and roughly 75 hours	wanted to know the size before starting a long run	commit 3a9f1c2	found 5 things to sort out before starting
2026-05-24T09:40:00Z	harness	took screenshots of the old version before changing anything	so we can compare old against new and catch any visual change	scripts/snapshot.sh, baseline/	saved 120 reference screenshots
2026-05-24T11:15:00Z	widget	moved the widget styles over without changing how it looks	keep the change small and the result identical	commit 7c21e0a, pixel-diff 0	looks identical, tests pass
2026-05-24T12:30:00Z	widget	threw out a helper's work because its screenshots were blank	checked the real files instead of trusting its summary	worktree reset	reverted, tightened the instructions for next time
```

<a id="logging-a-row"></a>
## 记录一行

按照您告诉队友您做了什么的方式编写每个条目。简单的语言，具体的行动，没有AI的说话或抽象的行话（**unslop**的技能也适用于日志文本）。

使用帮助器 `scripts/log.sh <logfile> <phase> <decision> <why> <evidence> <result>`。它会标记 `ts`，在首次使用时写入标头，去除杂散制表符/换行符，并在以 `=`、`+`、`-` 或 `@` 开头的任何单元格前面加上单引号。附加一行的裸 `printf` 也可以工作，但如果单元格来自生成的或用户提供的文本，请注意这些相同的字节。

记录决策点和检查点，而不是每个操作：选择分叉、完成验证结果的单元、触发枢轴或恢复、出现阻止者、固定门。对于循环运行，每次迭代一行。跳过琐碎和不言而喻的事情。

一次运行是一次代理对话，包括其后续回合及其任何摘要。接机、更换代理或新的聊天会开始新的运行。当一次运行添加到已有行的日志时，其第一行具有阶段 `start`，并且在另一次运行的 `start` 行之后其第一行也是如此。因此，稍后返回日志的运行首先读取日志的最后几行，以查看此后另一个运行是否写入。 `start` 行命名此运行未写入的之前的 `ts` 行范围，其证据命名此运行，例如其代理 ID。仅使用相位 `start`。

<a id="where-it-lives"></a>
## 它住在哪里

默认情况下，日志是工作产物，未提交。将其保留在工作目录中的 `decisions.tsv` 中，或者当同时运行多个工作时将其保留在 `.audit/<task-slug>.tsv` 中，并将其保留在 git 之外。

仅当工作足够雄心勃勃以至于审阅者需要线索来信任结果时才提交它。

<a id="rules"></a>
## 规则

- 仅追加。错误的调用会得到一个新行来取代它。切勿编辑或删除历史记录。
- 更喜欢由提交的脚本产生的证据，而不是手工制作的一次性证据（**在结构中编码课程**原则技能）。

<a id="audit-the-log-against-the-transcript"></a>
## 根据记录审核日志

运行结束时，在交还之前，请检查日志是否属实。从活动工作区的会话目录中读取此运行的记录：在 Cursor 中，系统提示符命名的 `agent-transcripts/` 目录。在Claude Code、`~/.claude/projects/<slug>/`（工作空间路径中每个非字母或数字的字符都变成“-”）。在Pi、`~/.pi/agent/sessions/--<slug>--/`。在 Codex 中，`~/.codex/sessions/` 文件的第一行 `payload.cwd` 等于工作空间路径。不要遍历每个项目的目录。读取不相关的私人聊天记录。对照实际发生的情况来回顾本次跑步的行数。它们的每个部分都从此运行的 `start` 行之一开始，或者如果此运行创建了日志，则从第一行开始，并在另一次运行的下一个 `start` 行结束：

- 检查每一行是否都映射到真实的决策或操作。
- 检查每一行的证据是否已解析并显示该行所主张的内容。
- 一个分叉、枢轴或放弃的方法塑造了工作但没有记录下来是一个差距。添加它。

纠正日志，而不是故事。审核不会编辑或删除一行，即使是虚构的一行。当一行既不记录真实的决策，也不记录真实的操作，或其声明或证据是错误的，请添加一行，用实际发生的情况和解析的指针来取代它。此审核不会检查此运行范围之外的行。如果这次运行自己的工作表明其中一个是错误的，请像任何错误的调用一样取代它。

<a id="cross-model-review-of-the-trail"></a>
## 路线的跨模型审查

在交还之前，在另一个供应商的模型上生成一个子代理，而不是完成工作的模型。自我审查不能替代。子代理读取审计跟踪和运行记录，然后标记用户应注意的内容。不是重做工作，而是扫描不理想或有风险的内容。根据 **poteto-mode** 技能的子代理部分，选择每个子代理的作业推理级别。

- 在证据薄弱或缺乏的情况下记录的决定。
- 跳过或声称的验证步骤没有在成绩单中提供证明。
- 事后看来有风险的选择（过早、扩大范围、掩盖症状）。
- 否则用户在随意浏览时可能会错过的间隙。

对于产生轨迹的运行的每个回复都以“注意”部分结尾。以审阅者的模型为主导（`reviewed by <model>`），然后列出指向特定行或时刻的每个标志。 “无标志”是一个有效值。型号名称不是。

<a id="reviewing-the-trail"></a>
## 回顾足迹

从上到下阅读，遵循证据指示，进行抽查。 GitHub 将提交的 TSV 呈现为表。 `column -s$'\t' -t decisions.tsv` 在终端中呈现它。

<a id="composing-this-skill"></a>
## 组成这个技能

其他技能将他们的审计跟踪路由到这里，而不是发明一个。按名称引用它并让它拥有格式。不要重述列。
