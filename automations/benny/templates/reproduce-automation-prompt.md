<a id="reproduce-automation-prompt"></a>
# 复现自动化提示

> 复制后的设置工作流程的源材料。在 `automate` 确认复制后的包已提交到将运行自动化的存储库中后，将此意图用自己的话写入内置 `automate` 草稿。

阅读并遵循 `.cursor/automations/benny/skills/reproduce-and-fix-issues/SKILL.md` 进行此运行。

配置来源。仅当在同一目标存储库中提交时，才包含此存储库相对路径。否则用自己的话写明配置值。切勿使用插件源或缓存路径：

```text
{{BENNY_CONFIG_PATH}}
```

触发：

```json
{
	"source_channel_id": "{{SLACK_CHANNEL_ID}}",
	"message_ts": "{{SLACK_MESSAGE_TS}}",
	"thread_ts": "{{SLACK_THREAD_TS_OR_EMPTY}}"
}
```

创建意图应将其描述为配置的源 Slack 通道中的新顶级报告。它应该包括配置的存储库、默认分支、问题跟踪器、控制适配器、功能映射和草稿拉取请求功能。

将源通道和根线程时间戳视为不可变。如果缺少或与配置不匹配，请停止而不发布。

只在此源线程中，等待由配置的分流身份发出的配置分流标记。仅针对 `[benny:bug]` 或 `[benny:performance]` 继续。

尝试复现前，必须先具备配置的控制适配器技能。通过真实的 UI 复现用于区分正常与异常行为的确切症状两次。验证现有的拉取请求或提交，且不改写已有修复。仅在确认复现且通过运行指令文件规定的修复门槛后才尝试限定范围的修复。

协调员是唯一的 Slack 消息发布者。每个子代理提示必须禁止 `SendSlackMessage`、`PostToSlack`、`chat.postMessage` 和所有其他 Slack 写入。子代理仅返回调查结果。

切勿在源频道中发布根消息。
