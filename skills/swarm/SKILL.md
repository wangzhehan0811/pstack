---
name: swarm
description: "资源分派 N 个并行工作人员，耗尽它们，并返回一份报告。用于/swarm、“swarm this”或并行覆盖、竞赛、挑战和探索。"
disable-model-invocation: true
---

<a id="swarm"></a>
# 并行协作

<a id="start"></a>
## 开始

在启动任何内容之前，打开一个待办事项列表，每个阶段一个条目。

1. 明确问题
2. Fan out
3. 骨料
4. 报告

<a id="phase-a-frame"></a>
## A阶段：框架

1. 说明完成的谓词和产物或报告群必须返回。
2. 选择形状。分成几片，让 N 个工人穿着相同的内裤进行比赛，或者将两者混合。对于种族或混合形状，请在生成前声明 `first pass`、`rank all` 或 `best-of`。
3. 从 pstack 设置文件中的 `swarm workers` 行中选择工作器模型（Cursor 中的 `~/.cursor/rules/pstack-models.mdc`、Claude Code 中的 `~/.claude/rules/pstack-models.md`、其他运行环境中的 `~/.agents/pstack-models.md`）。如果该文件或该行丢失，请使用 `claude-opus-5-5-high-fast`。对于 `auto` 或 `inherit-parent`，省略 `model`，以便工作器在父模型上运行。如果您的子代理工具拒绝某个标识，请使用默认标识并明确说明。如果它拒绝默认值，请使用其错误消息或运行环境型号列表中最接近的同系列有效标识。对于模特比赛，请预先命名每个手臂的模特。根据 **poteto-mode** 技能的子代理部分，选择每个子代理的作业推理级别。
4. 当每个worker写入时，给它自己的可写输出。当工作人员验证或测量提交时，每个摘要都会指定确切的 SHA。测量简介还命名了方法（样本数量、样本是什么、顺序）。工作人员将两者记录在其结果中。

<a id="phase-b-fan-out"></a>
## B阶段：并行分派

使用 `subagent_type: generalPurpose`、`environment: "cloud"`、`run_in_background: true` 和步骤 3 模型在一条消息中生成所有 N 个工作线程，对于 `auto` 或 `inherit-parent` 未设置。仅当工作人员需要访问用户计算机上的某些内容时，才使用 `environment: "local"`。

当工作线程必须从非默认推送分支启动时，请传递 `cloud_base_branch`。

**其他运行环境。** 这些参数属于Cursor的`Task`工具，`environment: "cloud"`运行Cursor云代理。在另一个运行环境中，使用其子代理工具：Claude Code（`subagent_type: general-purpose`）中的`Agent`，OpenCode（`subagent_type: general`）中的`task`，Codex中的`spawn_agent`。工作人员在本地运行，因此为每个工作人员提供自己的工作树或输出路径。保留摘要和模型。删除您的工具没有的参数。如果您的运行环境没有子代理工具（如 Pi 中没有扩展），请自行运行工作程序，一个接一个。

每份简报都是独立的。包括目标、范围、精确切片或竞赛臂、如何验证以及报告内容。报告使用 `PASS`、`ISSUES` 或 `BLOCKED` 提供证据。可以证明缺陷的工作人员报告 `ISSUES` 并列出它可以证明的每个问题，而不仅仅是第一个问题。

如果工人退出，请继续执行 N-1 并记下。

<a id="phase-c-aggregate"></a>
## C 阶段：聚合

读取终端结果。删除不记录 SHA 的结果并处理其简短名称，并重生该工作程序一次。第二次失误后，记录差距。差距不算是通过。为了覆盖，每个所需的切片都需要一个结果。对于比赛，请应用预先声明的选择规则。使用第一遍、排名全部或最佳。请勿粘贴未加工的工人垃圾场。

<a id="phase-d-report"></a>
## D 阶段：报告

返回一份包含结果表的综合聊天报告，发布俏皮话、差距或退出，以及使用时的比赛规则。
