<a id="triage-automation-prompt"></a>
# 问题分流自动化提示

> 复制后的设置工作流程的源材料。在 `automate` 确认复制后的包已提交到将运行自动化的存储库中后，将此意图用自己的话写入内置 `automate` 草稿。

阅读并遵循 `.cursor/automations/benny/skills/triage-issue-reports/SKILL.md` 进行此运行。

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

创建意图应将其描述为配置的源 Slack 通道中的新顶级报告。

将源通道和根线程时间戳视为不可变。如果其中之一丢失或与配置不匹配，请停止而不发布或写入问题跟踪器。

提交的运行指令文件包含分类、附件审查、原因追踪、路由、问题去重、跟踪器写入和最终结论的规则。不发布任何进度消息。切勿在源频道中发布根消息。

协调员是唯一的 Slack 消息发布者。任何委派的工作人员都必须是只读的，仅返回结果，并收到对每个 Slack 写入操作的明确禁止。

仅发布一条结论，并以恰好一个配置的标记收尾：

```text
[benny:bug]
[benny:performance]
[benny:other]
```

Bug 或性能标记可能会添加 `tracker=<URL>`。
