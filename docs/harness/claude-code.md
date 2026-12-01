<a id="pstack-in-claude-code"></a>
# pstack 在 Claude Code

pstack 技能使用 Cursor 名称。在 Claude Code 中，每个会话读取此文件一次，然后将技能中的每个 Cursor 名称映射到下表。 `<pstack>` 表示保存 `skills/` 和 `docs/` 的文件夹。如果 Cursor 字段没有行，请将其删除并说明。切勿传递工具架构拒绝的字段或值。

<a id="tools"></a>
## 工具

| Cursor | Claude Code |
| --- | --- |
| `Task` | `Agent` |
| `AskQuestion` | `AskUserQuestion`。 在 `-p` 模式下该工具不可用，改用普通文字提问。 |
|打开待办事项列表，或将步骤复制到待办事项列表工具 |如果会话提供 `TodoWrite`，请使用它。否则，请将列表保留在您的回复中，并在每个阶段进行更新。 |
|运行另一个 pstack 技能（`/name` 或“**名称**技能”）| `Read` `<pstack>/skills/<name>/SKILL.md` 并遵循它。 `Skill` 工具拒绝大多数 pstack 技能。当您告诉用户键入时，请写 `/pstack:<name>`。 |
| `Grep`、`Glob` | 会话没有 `Grep` 或 `Glob` 时，通过 `Bash` 使用 `rg`。 |

<a id="subagent-fields"></a>
## 子代理字段

| Cursor | Claude Code |
| --- | --- |
| `subagent_type: generalPurpose` | `subagent_type: "general-purpose"` |
| `poteto-agent`, `comment-sicko` | `pstack:poteto-agent`, `pstack:comment-sicko` |
| `poteto-agent` 文件中的 `model:` 行 |它保存的是 Cursor 模型标识。在生成 `pstack:poteto-agent` 的每个 `Agent` 调用上传递 `model` 和 `effort`，并与模型表进行映射，避免将该 Cursor 标识直接传给 API。 |
| `readonly: true` | `subagent_type: "Explore"`。它保留了`Bash`，所以简报还说“不要编辑文件”，并在执行后检查`git status`。 |
| `readonly: false` | `general-purpose`。它保留会话的 MCP 服务器。 |
| `environment: "cloud"` | `isolation: "worktree"`。明确指定执行者要检出的分支或提交。 |
| `environment: "local"` |忽略。 |
| `cloud_base_branch: <b>` |告诉执行者先检出 `<b>`。 |
| `run_in_background: true` |忽略。子代理默认在后台运行，并在完成时通知您。 |
| `resume` |生成一个新代理并将先前的结果粘贴到它的任务说明中。 |
| `file_attachments` |在任务说明中列出路径。 |

<a id="models"></a>
## 模型

| Cursor | Claude Code |
| --- | --- |
| `claude-<family>-<version>-<effort>[-fast]`，如`claude-opus-5-5-xhigh` | `model: "opus"` 和 `effort: "xhigh"`。 `model` 仅接受 `opus`、`sonnet`、`haiku`、`fable`。去掉 `-fast`。 |
| `gemini-*` 或其他非 Claude 标识 |省略 `model`，以便代理在会话模型上运行，并这么说。 |
| `auto` 或 `inherit-parent` |省略 `model`。 |
| `pstack-models.mdc` 规则，`~/.cursor/rules/pstack-models.mdc` | `~/.claude/rules/pstack-models.md`。 Claude Code 将其加载到每个新会话中，因此其角色配置行已在上下文中。如果不是，请阅读该文件。如果文件或角色的行丢失，请使用技能的默认标识。 |
|角色值`<model> <effort>`，如`opus high` | `model: "opus"` 和 `effort: "high"`。 |

<a id="setup-pstack"></a>
## setup-pstack

Claude Code 将 `~/.claude/rules/` 中的每个 `.md` 文件加载到每个新会话中，因此 `setup-pstack` 在那里写入其规则。按照其步骤进行这些更改：

- 检测。检测到的模型是 `Agent` 工具架构列出的 `model` 值，每个模型都有来自其 `effort` 值的推理级别。将实际模型写为`<model> <effort>`，比如`opus xhigh`。推理级别是最后一个标记，因此预算步骤按书面方式进行。
- 默认值。将每个默认标识与上面的行进行映射：`claude-opus-5-5-xhigh-fast` 是 `opus xhigh`、`claude-opus-5-5-high-fast` 是 `opus high`、`claude-fable-5-2-high` 是 `fable high`、`gemini-4-neon-xhigh` 是 `inherit-parent`。
- 写入。写入 `~/.claude/rules/pstack-models.md`（不含 YAML 前置信息），然后是注释行、`# budget` 行以及步骤 5 中的每个角色一行。覆盖整个文件。切勿将角色行放在 `CLAUDE.md` 或 `AGENTS.md` 中。

<a id="paths"></a>
## 路径

| Cursor | Claude Code |
| --- | --- |
| `.cursor/skills/`, `~/.cursor/skills/` | `.claude/skills/`, `~/.claude/skills/` |
| `~/.cursor/plugins/`, `.cursor-plugin/plugin.json` | `~/.claude/plugins/`, `.claude-plugin/plugin.json` |
| `.cursor/rules/*.mdc`，始终适用的规则| `CLAUDE.md`，或 `AGENTS.md`（当不存在 `CLAUDE.md` 时）。 Claude Code 从不读取 `.mdc` 文件。模型规则是个例外。请参阅模型。 |
| `https://github.com/cursor/plugins/blob/main/pstack/<path>` | `<pstack>/<path>`（当该文件存在时）。该插件附带各项技能、`docs/guide/` 和 `README.md`。读取本地副本并且永远不要获取它。当用户需要链接时，向他们提供 URL。 |
| `~/.cursor/projects/<slug>/agent-transcripts/` 中的会话记录 | `~/.claude/projects/<slug>/<session>.jsonl`。标识是工作空间路径，其中 `/` 和 `.` 更改为 `-`，因此 `/Users/you/proj` 为 `-Users-you-proj`。该文件夹中最新的 `.jsonl` 就是当前会话。其 `<session>/subagents/` 文件夹保存子代理记录。只读此工作区的文件夹。 |

<a id="cursor-only-features"></a>
## Cursor 独有的功能

Claude Code 没有 Cursor 自动化、Bugbot、Cursor 云代理或内置 PR 工具。当某个步骤需要时，请在回复中添加一行 `Skipped in Claude Code: <step>. <reason>.`，然后继续下一步。不要停止、询问或重试。当后续步骤需要跳过的步骤所做的内容（例如 URL 或密钥）时，请保留占位符并在行中命名。

| Cursor | Claude Code |
| --- | --- |
| Cursor 自动化：例程、`update_state` 例程调用、`api2.cursor.sh/automations` Webhook、例程唤醒和 `SendToUser` 机密值请求 |跳过该行。 |
| Bugbot | Bugbot 对 GitHub PR 的评论是普通的审查线程，因此按该步骤给出的代码托管平台命令分流处理即可。当 PR 没有 Bugbot 检查或注释时，跳过启动、等待或配置 Bugbot 的步骤。 |
| Cursor 云代理| `environment: "cloud"` 映射到工作树，如子代理字段中一样。跳过需要云代理本身的步骤，例如其仪表板状态或其自己的计算机。 |
|内置 PR 工具 |使用该步骤给出的 forge 命令，例如 `gh pr create`。这不是跳过，所以不要写任何行。 |
