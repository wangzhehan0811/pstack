<a id="benny"></a>
# benny

benny 为您提供了两个处理 Slack 问题报告的 Cursor 自动化。其中一个分流每份报告。另一个复现已确认的错误，并可能准备一个小的草稿修复。

此目录中的文件是尚未启用的安装与自动化源文件。它们不显示为斜杠技能。

<a id="set-it-up"></a>
## 设置它

1. 将 Cursor 指向 [`FOR_AGENTS.md`](./FOR_AGENTS.md) 并指定目标存储库。
2. 让安装程序将整个目录合并到 `.cursor/automations/benny/` 的目标中。它必须保留仅存在于目标目录的文件并检查冲突，而不是覆盖本地编辑。
3. 让安装程序在目标存储库的 `.cursor/settings.json` 中启用 pstack 以实现共享依赖项：

```json
{
	"plugins": {
		"pstack": { "enabled": true }
	}
}
```

4. 将用户拥有的配置保留在复制包之外，例如在 `.cursor/benny/` 中。根据需要调整[`configuration.example.yaml`](./templates/configuration.example.yaml)和[`feature-map.example.md`](./skills/reproduce-and-fix-issues/references/feature-map.example.md)。
5. 在启用任一自动化之前提交 `.cursor/settings.json`、`.cursor/automations/benny/` 和任何不含机密的配置。
6. 审查每个新的自动化草稿或更新编辑器中的现有自动化。然后发送无害的测试报告并验证每条源频道消息是否都位于原始线程内。
