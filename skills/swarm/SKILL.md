---
name: swarm
description: "将任务分派给 N 个并行执行者，收齐结果并返回一份报告。适用于 /swarm、“并行处理这个”或并行覆盖、竞速、挑战和探索。"
disable-model-invocation: true
---

<a id="swarm"></a>
# 并行协作

<a id="start"></a>
## 开始

在启动任何内容之前，打开一个待办事项列表，每个阶段一个条目。

1. 明确问题
2. 并行分派
3. 汇总
4. 报告

<a id="phase-a-frame"></a>
## A 阶段：明确任务

1. 说明完成条件，以及协作组必须返回的产物或报告。
2. 选择协作方式。将任务拆成分片，让 N 名执行者按相同任务说明竞速，或混合两种方式。对于竞速或混合方式，请在生成前声明 `first pass`、`rank all` 或 `best-of`。
3. 从 pstack 设置文件中的 `swarm workers` 行中选择执行者模型（Cursor 中的 `~/.cursor/rules/pstack-models.mdc`、Claude Code 中的 `~/.claude/rules/pstack-models.md`、其他运行环境中的 `~/.agents/pstack-models.md`）。如果该文件或该行丢失，请使用 `claude-opus-5-5-high-fast`。对于 `auto` 或 `inherit-parent`，省略 `model`，以便执行者在父模型上运行。如果您的子代理工具拒绝某个标识，请使用默认标识并明确说明。如果它拒绝默认值，请使用其错误消息或运行环境模型列表中最接近的同系列有效标识。进行模型竞速时，提前说明每个分组使用的模型。根据 **poteto-mode** 技能的子代理部分，选择每个子代理的作业推理级别。
4. 每名执行者需要写入时，为其分配独立的可写输出位置。当执行者验证或测量提交时，每份任务说明都必须指定准确的 SHA。测量任务说明还必须指定方法（样本数量、样本是什么、顺序）。执行者将两者记录在其结果中。

<a id="phase-b-fan-out"></a>
## B阶段：并行分派

使用 `subagent_type: generalPurpose`、`environment: "cloud"`、`run_in_background: true` 和步骤 3 模型在一条消息中生成所有 N 个执行者，值为 `auto` 或 `inherit-parent` 时不设置模型参数。仅当执行者需要访问用户计算机上的某些内容时，才使用 `environment: "local"`。

当执行者必须从非默认推送分支启动时，请传递 `cloud_base_branch`。

**其他运行环境。** 这些参数属于Cursor的`Task`工具，`environment: "cloud"`运行Cursor云代理。在另一个运行环境中，使用其子代理工具：Claude Code（`subagent_type: general-purpose`）中的`Agent`，OpenCode（`subagent_type: general`）中的`task`，Codex中的`spawn_agent`。执行者在本地运行，因此为每个执行者提供自己的工作树或输出路径。保留任务说明和模型选择。删除您的工具没有的参数。如果您的运行环境没有子代理工具（如 Pi 中没有扩展），请自行运行工作程序，一个接一个。

每份任务说明必须自包含。包括目标、范围、精确切片或竞速分组、如何验证以及报告内容。报告使用 `PASS`、`ISSUES` 或 `BLOCKED` 提供证据。可以证明缺陷的执行者报告 `ISSUES` 并列出它可以证明的每个问题，而不仅仅是第一个问题。

如果执行者退出，请继续执行 N-1 并记下。

<a id="phase-c-aggregate"></a>
## C 阶段：聚合

读取最终结果。若结果未记录任务说明要求的 SHA 和方法，则弃用该结果，并重新启动该执行者一次。第二次失误后，记录差距。差距不算是通过。覆盖型任务的每个必需分片都须有结果。对于竞速，请应用预先声明的选择规则。按 `first pass`、`rank all` 或 `best-of` 规则选择。请勿粘贴未加工的执行者原始输出。

<a id="phase-d-report"></a>
## D 阶段：报告

在对话中返回一份汇总报告，包含结果表、每项问题的一句话摘要、缺失覆盖或退出情况，以及适用时的竞速选择规则。
