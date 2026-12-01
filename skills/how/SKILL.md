---
name: how
description: "用于“X 是如何工作的”、更改某些内容之前的代码演练以及放置/所有权/分层问题（“这个应该放在哪里”、“哪个包拥有这个”、“这是正确的层吗”）。解释子系统架构、运行时流程、便于上手的心智模型。用 `why` 了解设计动机。"
disable-model-invocation: true
---

<a id="how"></a>
# 如何实现

探索代码库来回答“X 是如何工作的？”问题。

如果范围不明确，请说明您的解释并进行探索。用户可以重定向。

<a id="1-explain"></a>
## 1. 解释

启动一个只读通用子代理，一次完成探索与解释：在 Cursor 中使用带有 `subagent_type: generalPurpose` 和 `readonly: true` 的 `Task`；在 Claude Code 中使用 `Agent`（`subagent_type: general-purpose`）；在 OpenCode 中使用 `task`（`subagent_type: general`）；在 Codex 中使用 `spawn_agent`。如果当前运行环境没有子代理工具，例如未安装扩展的 Pi，就自行完成探索和撰写。向子代理提供用户问题和以下任务说明：

> 您正在为一位高级工程师撰写架构解释。探索代码库并编写一个解释，以便不熟悉该领域的高级工程师可以阅读并得出可靠的心智模型。他们应该充分了解该架构，以便能够自信地开始使用它工作。您对代码库具有只读访问权限。

<a id="2-present"></a>
## 2. 展示

显示子代理的输出。为了清晰起见或对话中的上下文进行少量编辑就可以了。不要实质性地重写它。
