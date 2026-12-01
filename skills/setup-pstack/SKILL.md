---
name: setup-pstack
description: "配置 pstack 每个角色使用哪些模型以及推理预算。检测您的可用模型并编写一条始终应用的规则来覆盖技能默认值。用于 /setup-pstack、“配置 pstack 型号”、“pstack 预算”或更改 pstack 的型号选择。"
---

<a id="setup-pstack"></a>
# 设置 pstack

写入pstack的模型设置，每个角色一个模型：

- **Cursor：** `~/.cursor/rules/pstack-models.mdc`，始终应用的规则。
- **Claude Code：** `~/.claude/rules/pstack-models.md`。 Claude Code 将 `~/.claude/rules/` 中的每个文件加载到每个新会话中。
- **所有其他运行环境**（Codex、Pi、OpenCode 等）：`~/.agents/pstack-models.md`。这些运行环境不会自行加载，因此 pstack 技能在选择模型时会读取此文件。

下面的“设置文件”是指您的运行环境的文件。在 Claude Code 中，如果该文件丢失，请改为阅读 `~/.agents/pstack-models.md`，该技能的旧版本在其中写入了该文件。

<a id="steps"></a>
## 步骤

<a id="1-detect-available-models"></a>
### 1. 检测可用型号

枚举您可以在此会话中传递给子代理的型号标识（Cursor `Task`、Claude Code `Agent`、OpenCode `task`、Codex `spawn_agent`）。那是可靠的来源。如果您的运行环境还有一个列出用户模型的命令，则出于完整性考虑更喜欢它（例如 `opencode models` 或 `pi --list-models`）。如果您无法检测到任何内容，请要求用户粘贴他们有权访问的标识。切勿写下您尚未确认可用的真实标识。别名 `inherit-parent` 和 `auto` 始终有效，即使未检测到标识也是如此。

<a id="2-load-current-state"></a>
### 2. 负载当前状态

默认的角色到模型映射是下面步骤 5 中所示的规则形状。如果设置文件已存在，则读取该文件并将其 `# budget` 行及其角色值视为当前选择。否则从这些默认值开始。角色不在步骤 5 中的线路（例如 `hardest tasks`、`architect runners`、`reflect tooling` 或 `why investigators`）来自已停用的角色。放下它。

较旧的默认设置将另一个 Gemini 型号放在面板座位上，然后是 `gemini-4-neon-high`。因此，在任何设置文件中，面板角色中的 `gemini-4-neon-high` 条目或 `gemini-4-neon-*` 以外的 `gemini-4-*` 条目（`arena runners`、`arena cross-judge pool`、`interrogate reviewers`）是旧的默认值。每一张都变成`gemini-4-neon-xhigh`。任何其他级别的 Gemini 4 Neon 条目均由用户选择并保留。告诉用户您替换了哪些条目。

不带 `# defaults: 3` 行的设置文件来自较旧的设置。该设置为每个角色编写了一行，因此其中一些值是旧的默认值，而不是选择。在步骤 3 之前，替换这些值：

- 恰好包含一个 `claude-fable-*` 条目、一个 `claude-opus-*` 条目和一个 `gemini-*` 条目的 `arena cross-judge pool` 列表（无论顺序如何）都会采用角色的步骤 5 列表。 Fable 和 Opus 是一家供应商，因此 Fable 条目只能判断 Opus 条目也可以的情况。
- `# budget: unlimited` 行变为 `large`，因为没有角色在 `xhigh` 之上运行。
- 如果设置文件也没有 `# defaults: 2` 行，则旧标识是与 `grok-*` 匹配的标识。 `feature, refactoring`、`bug-fix`、`perf-issue`、`hillclimb` 或 `swarm workers` 中的旧标识采用角色的步骤 5 默认值。在面板角色（`arena runners`、`arena cross-judge pool`、`interrogate reviewers`）中，恰好包含一个 `claude-opus-*` 条目和一个旧标识的列表（无论顺序如何）都会采用该角色的步骤 5 列表。在任何其他列表中，每个旧标识都变为 `claude-opus-5-5-high-fast`。

每个其他值都是用户的选择并保留，包括任何其他角色中的旧标识以及每个 `inherit-parent` 或 `auto` 值。告诉用户您替换了哪些值。

<a id="3-budget-map-and-confirm"></a>
### 3. 预算、地图并确认

**(a) 询问预算。** 优先使用结构化问题工具（Cursor 中的 `AskQuestion`、Claude Code 中的 `AskUserQuestion`、OpenCode 中的 `question`）而不是自由文本。为这三个选项提供这些确切的标签，并在规则记录一项时命名当前预算。如果没有规则，则假设 `large` 与技能默认值匹配。

- `large — xhigh reasoning`
- `medium — high reasoning`
- `small — medium reasoning`

**(b) 应用它。** 根据技能默认值构建工作表，并在重新运行时保留您按家族、列表或别名更改的任何角色（`inherit-parent`、`auto`）。家族是 **arena** 技能的 A 阶段定义的家族，因此 Fable 是它自己的家族。每个角色都有一个目标推理级别，这是由预算移动的默认推理级别。 `large` 保留，`medium` 降低一级，`small` 降低两级，在梯子上 `xhigh` > `high` > `medium` > `low`。没有角色运行在 `xhigh` 之上，并且梯子底部的目标停留在那里。大多数默认值位于 `xhigh`，每个预算标签都会列出这些值的位置。将角色中每个真实标识（包括面板条目）的推理级别标记设置为角色的目标。推理级别标记是最后一个标记，或者是后面的 `fast` 之前的标记。如果结果不是检测到的标识，请使用同一系列检测到的最高推理级别等于或低于目标的标识，否则将角色标记为需要选择。 `inherit-parent` 和 `auto` 不变。所以`medium`将`claude-opus-5-5-xhigh-fast`变成`claude-opus-5-5-high-fast`，`claude-opus-5-5-high-fast`变成`claude-opus-5-5-medium-fast`，`small`将它们变成`claude-opus-5-5-medium-fast`和`claude-opus-5-5-low-fast`。 Opus 5.5 始终运行其 `-fast` 标识，因此每个 Opus 5.5 值均以 `-fast` 结尾。 Fable 5.2 和 Gemini 没有快速标识，因此切勿编写。 Gemini 4 Neon 标识从 `low` 运行到 `xhigh`，没有 `max` 或 `fast` 标识，因此其座位运行在 `gemini-4-neon-xhigh`（其顶部标识）。面板角色中的 Gemini 4 Neon 条目有自己的目标，`xhigh` 由预算移动，因此 `large` 保留 `gemini-4-neon-xhigh`，`medium` 写入 `gemini-4-neon-high`，`small` 写入`gemini-4-neon-medium`。

**(c) 显示角色并确认。** 显示每个角色及其模型，将未在检测到的集合中的任何真实标识标记为需要选择。还列出步骤 2 中删除的每一行。询问是否接受原样或更改特定角色，提供 `xhigh` 或以下检测到的模型以及 `inherit-parent` 和 `auto`（两者都意味着：此角色在父聊天模型上运行，这就是 Auto 用户保持 Auto 状态的方式）作为选项。与自由文本相比，更喜欢结构化问题工具。对于面板角色（竞技场跑步者、询问审阅者），该值是一个列表，每个条目运行一个子代理，包括别名条目，因此列表长度设置计数。 `arena cross-judge pool`也是一个列表，但是Arena运行一个评委。它仅按列表顺序尝试来自父级供应商以外的供应商的值，因此请按优先顺序进行排序。 Fable 和其他 Claude 型号是一个供应商。 `inherit-parent` 或 `auto` 值从不进行判断。 `swarm workers` 是每个工人的默认模型，除非竞赛或比较为每个手臂分配了另一个模型。

<a id="4-validate"></a>
### 4. 验证

每个真实的标识必须位于检测到的集合中且位于 `xhigh` 或以下。 `inherit-parent` 和 `auto` 始终通过。如果所选的真实标志不可用，请停下来再次询问。

<a id="5-write-the-rule"></a>
### 5. 编写规则

使用 `# defaults: 3` 行、带有所选标签和标签名称的推理级别的 `# budget` 行以及每个角色一行写入设置文件，使用与 poteto-mode 使用的相同标签。在Cursor中，将下面的前言与`alwaysApply: true`一起包含在内。在其他运行环境中，编写没有前面内容的设置文件（从第一行 `#` 开始）。覆盖整个文件，以便重新运行保持幂等性。形状：

```
---
description: pstack per-role model choices (overrides skill defaults)
alwaysApply: true
---
# pstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit the subagent `model` and spawn a general-purpose subagent). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: large (xhigh)
feature, refactoring: claude-opus-5-5-xhigh-fast
bug-fix: claude-opus-5-5-xhigh-fast
perf-issue: claude-opus-5-5-xhigh-fast
hillclimb: claude-opus-5-5-xhigh-fast
judgment and prose: claude-opus-5-5-xhigh-fast
arena runners: claude-fable-5-2-high, claude-opus-5-5-high-fast, gemini-4-neon-xhigh
arena cross-judge pool: claude-opus-5-5-high-fast, gemini-4-neon-xhigh
swarm workers: claude-opus-5-5-high-fast
interrogate reviewers: claude-fable-5-2-high, claude-opus-5-5-high-fast, gemini-4-neon-xhigh
```

<a id="6-confirm"></a>
### 6. 确认

告诉用户哪个文件被写入。在Cursor和Claude Code中，适用于新会话。在其他运行环境中，pstack技能在选择模型时会读取`~/.agents/pstack-models.md`。重新运行此技能会更新它。

<a id="7-offer-a-verification-skill-optional"></a>
### 7. 提供验证技能（可选）

检查项目是否有办法驱动真实应用程序以进行证明（`verify-*` 技能，或现有的运行环境）。如果没有，请提供一次：“想要一项项目本地验证技能，以便代理可以按照用户的方式驱动应用程序并证明更改有效？我可以使用 /create-verification-skill 生成一个。”如果是，则调用 `/create-verification-skill`（解析安装 pstack 的位置：工作区、用户或插件）。如果不，继续前进，不要推动。

<a id="8-offer-a-formal-verification-skill-optional"></a>
### 8. 提供正式的验证技能（可选）

检查项目是否已经具有正式的验证技能（针对代码运行模型检查器、证明或其他验证器的项目技能）。如果没有，请提供一次：“想要一种形式验证技能，以便代理可以证明代码的关键属性在范围内的每种情况下都适用，而不仅仅是测试达到的情况？我可以使用 /create-formal-verification-skill 生成一个。”如果是，则调用 `/create-formal-verification-skill`（解析安装 pstack 的位置：工作区、用户或插件）。如果不，继续前进，不要推动。
