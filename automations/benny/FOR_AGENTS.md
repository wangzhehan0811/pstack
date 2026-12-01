<a id="benny-automation-intent"></a>
# benny 自动化意图

<a id="what-i-want-to-automate"></a>
## 我想要自动化什么

我想要两个 cursor 自动化在一个松弛的问题通道中协同工作。

<a id="automation-1-triage-issue-reports"></a>
### 自动化1：问题分流问题报告

- 触发器：当有人在我配置的源Slack 频道中发布新的顶级报告时，我希望此自动化在该报告上启动并保留其原始线程坐标。
- 行为：我希望它读取线程和附件，将报告分类为错误或性能问题、功能请求、问题或反馈或重新路由，并在路由之前跟踪可能的所属层。
- 跟踪器：我希望它在我配置的跟踪器中搜索重复项，更新可信重复项，并仅针对明显的全新错误创建票证。
- 工具：我想要松弛线程读取和回复访问、我配置的跟踪器集成以及我的可选路由映射。
- 结果：我想要源线程中的一个回复，并带有简短的判决和 `[benny:bug]`、`[benny:performance]` 或 `[benny:other]`。 bug 或性能标记可能包含跟踪器 URL。
- 边界：我从不希望这种自动化在源通道中发布根消息。

<a id="automation-2-reproduce-and-fix-confirmed-bugs"></a>
### 自动化 2：重现并修复已确认的错误

- 触发器：我希望此自动化从相同的新顶级报告或设置期间选择的另一个受支持的触发器开始，然后等待原始线程中的可信问题分流标记。
- 盖茨：我希望当有人明确拥有修复程序时它就停止。如果现有的拉取请求或合并的提交可以修复报告，我想要验证而不是竞争性更改。
- 行为：我希望它使用我配置的控制适配器和功能图，通过真实的用户界面重现确切的症状两次，并捕获屏幕截图、视频和只读状态交叉检查。
- 修复：我希望它验证现有的拉取请求而不对其进行创作。在确认复现后，它可能会尝试一种有限的根本原因修复，在测试成本较低时使用 tdd，抽出变更影响范围，并仅在前后证明通过时才打开草稿拉取请求。
- 工具：我想要松弛线程读取和回复访问、存储库和历史记录访问、草稿拉取请求创建、我配置的跟踪器和我的控制适配器。
- 结果：我想要源或可选操作线程中的证据和经过验证的结果，以及可选的拉取请求草案。更新应该简洁。
- 边界：我从不希望这种自动化在源通道中发布根消息。

<a id="shared-rules"></a>
### 共同规则

- 我希望源通道和根线程坐标在整个运行过程中保持不变。
- 我将实用程序和调试机器人视为证据，而不是委托或确定所有权。
- 我允许子代理提供帮助，但他们不能发布到 slack 或接收 slack 凭证。
- 我希望将整个包提交到目标存储库中的 `.cursor/automations/benny/` 处。它的`SKILL.md`文件是直接的自动化指令，没有注册插件技能。
- 我希望通过目标存储库提交的 `.cursor/settings.json` 启用 pstack 仅适用于共享依赖项，例如 `why`、`tdd`、`unslop` 以及所需的原则技能。
- 我希望每个实时自动化提示直接读取其提交的操作文件。我不需要插件缓存路径、复制的摘录或斜线技能发现。
- 我将用户拥有的配置、功能映射、路由映射和机密保留在 `.cursor/automations/benny/` 之外，因此包刷新无法覆盖它们。
- 我希望当通道坐标、跟踪器访问、控制适配器或特征图丢失或不确定时，两个自动化都无法关闭。
- 我只想要草稿拉取请求。不要合并或部署。

<a id="my-configuration"></a>
### 我的配置

- 源Slack 频道：`<channel>`
- 可选操作通道：`<channel or none>`
- 存储库和默认分支：`<repo>`、`<branch>`
- 追踪器：`<type, team, project, labels, intake status>`
- 路线图：`<path or none>`
- 问题分流身份：`<slack identity>`
- 控制技能：`<configured skill or adapter>`
- 特征图：`<committed same-repo path outside the copied pack, or behavior to paraphrase>`
- 型号：`<triage, reproduce, code, media review>`
- 状态表情符号字符串：`<seen, reproducing, reproduced, blocked, fixing, failed, pull request opened>`
- 预算：`<polling, verdict wait, follow-up, repro, rejection, fix>`
- 可选机器人令牌功能：`<none, file download, or editable operations status>`

从[`configuration.example.yaml`](./templates/configuration.example.yaml)和[`feature-map.example.md`](./skills/reproduce-and-fix-issues/references/feature-map.example.md)开始。将它们复制并填充到此包之外，例如在 `.cursor/benny/` 下。将秘密值保存在秘密管理者或环境中。

<a id="for-the-agent"></a>
## 对于代理

人们通过将 cursor 指向该文件来进入设置。不要寻找或调用已发现的 benny 斜线技能。

1. 询问哪个存储库将运行自动化。
2. 将包含此 `FOR_AGENTS.md` 的目录视为源包。
3. 将整个源包合并到 `<target-repository>/.cursor/automations/benny/` 中。
4. 保留每个仅目标文件。切勿删除不相关的文件或覆盖用户拥有的配置、功能映射或路由映射。
5. 当源管理路径中的现有目标文件不同时，请检查差异并合并，而不丢弃本地编辑。如果所有权不明确，请在更换之前停下来询问。
6. 验证复制的 `FOR_AGENTS.md` 和 `skills/setup-benny/SKILL.md` 是否存在于目标存储库中。
7. 直接从目标存储库阅读并关注 `.cursor/automations/benny/skills/setup-benny/SKILL.md`。

我希望您将此条目合并到目标存储库的 `.cursor/settings.json` 中：

```json
{
	"plugins": {
		"pstack": { "enabled": true }
	}
}
```

保留所有不相关的设置和插件。当现有文件使用 jsonc 时，保留注释和有效的 jsonc 语法。

我想要来自植根于目标存储库的新代理的验证。确认pstack的`why`、`tdd`、`unslop`以及benny使用的原理技能在项目范围内解析。不计算从当前会话或用户范围的安装加载的技能。

如果项目范围的插件不可用或任何共享依赖项未解决，请停止并解释失败的原因。不要将 `.cursor/automations/benny/skills/` 添加到插件清单或期望其文件出现在斜线技能列表中。

告诉我，在启用任一自动化之前，必须提交 `.cursor/settings.json`、`.cursor/automations/benny/` 和任何引用的无秘密配置。在我明确要求之前，不要创建或更新自动化。

首次创建时，使用内置 `/automate` 一次用于问题分流，一次用于复现和修复。在开始第二个自动化之前，完成第一个自动化的草稿审查、批准、准备情况检查和自动化编辑器移交。

将这个意图和最终的配置解释到每个草案中。问题分流提示必须阅读并遵循 `.cursor/automations/benny/skills/triage-issue-reports/SKILL.md`。复现提示必须阅读并遵循`.cursor/automations/benny/skills/reproduce-and-fix-issues/SKILL.md`。仅在 `/automate` 确认它们已提交到将运行自动化的存储库中后，才使用这些存储库相对路径。

对于现有自动化，请勿使用 `/automate` 检查或更新它们。验证配置，然后使用复制的设置文件中的简洁字段清单，以便我可以直接在其编辑器中编辑每个自动化。不要创建重复项。
