---
name: setup-benny
description: "配置 Benny 并准备其问题分流和复现自动化。安装 Benny 或更改其 Slack、跟踪器、存储库、路由、控制、模型或预算设置时使用。"
disable-model-invocation: true
---

<a id="set-up-benny"></a>
# 设置 Benny

Benny 作为 pstack 内的休眠自动化包交付。插件清单仅公开 pstack 的普通技能根；这个文件和两个运行指令文件都不是斜杠技能。

人类通过将 Cursor 指向包的 `FOR_AGENTS.md` 来进入设置。引导流程将整个包复制到目标存储库中，然后直接在 `.cursor/automations/benny/skills/setup-benny/SKILL.md` 处读取该文件。

Benny 需要外部配置和两个实际运行的 Cursor 自动化。

在用户明确要求之前，不要创建或更新自动化。切勿在插件文件、提示或提交的配置中放置机密值。

<a id="1-copy-the-pack-and-enable-shared-pstack-skills"></a>
## 1.复制包并启用共享pstack技能

在请求 Benny 配置和调用内置 `/automate` 技能之前执行此操作。

询问哪个存储库将运行自动化。源码包是包含`FOR_AGENTS.md`的目录。目的地是 `<target-repository>/.cursor/automations/benny/`。

将整个源包合并到目标中：

1. 当目的地不存在时创建该目的地。
2. 将每个源文件复制到相同的相对路径。
3. 保留仅存在于目标目录的文件。切勿在安装或刷新过程中删除不相关的文件。
4. 将用户拥有的配置、功能映射和路由映射保留在目标之外。切勿覆盖它们。
5. 当现有的由源包管理的文件不同时，检查差异并合并，而不丢弃本地编辑。如果所有权不明确，请在更换之前停下来询问。
6. 验证目标是否包含 `FOR_AGENTS.md`、此安装文件、两个运行指令文件、它们的引用和模板。

如果已从目标目的地读取此文件，请将副本视为完整并在继续之前运行相同的验证。

将 pstack 添加到目标存储库的 `.cursor/settings.json`。如果该文件或 `.cursor` 目录不存在，请创建它。

将此条目合并到现有的 JSON 或 JSONC 中：

```json
{
	"plugins": {
		"pstack": { "enabled": true }
	}
}
```

保留每个不相关的顶级设置和每个其他插件条目。如果 `plugins.pstack` 已存在，则仅更改其 `enabled` 值。当文件使用 JSONC 时，保留注释和有效的 JSONC 语法。编辑文件后验证该文件。

重新加载目标项目或启动一个以该项目为工作根目录的新代理。验证这些共享 pstack 技能是否从项目范围中解析：

- `why`
- `tdd`
- `unslop`
- `principle-separate-before-serializing-shared-state`
- `principle-minimize-reader-load`
- `principle-guard-the-context-window`
- `principle-sequence-verifiable-units`
- `principle-fix-root-causes`
- `principle-prove-it-works`

不计入从当前会话或用户范围的插件加载的技能。检查必须显示目标存储库中的新代理通过项目设置接收 pstack。

如果项目范围的插件安装不可用或任何共享依赖项未解决，请停止并解释失败。

Benny 文件直接从 `.cursor/automations/benny/` 读取。不要将该目录添加到插件清单中，也不要期望其 `SKILL.md` 文件出现在斜杠技能列表中。

告诉用户在启用任一自动化之前必须提交 `.cursor/settings.json`、`.cursor/automations/benny/` 和任何引用的不含机密的配置。除非用户要求，否则不要提交它们。

一旦通过此检查，实际运行的自动化提示可能会通过其稳定的存储库相对路径读取已提交的运行指令文件。这些提示不得嵌入插件缓存路径或复制文件内容。

<a id="2-adapt-the-configuration"></a>
## 2. 调整配置

打开这些复制后的示例：

- `../../templates/configuration.example.yaml`
- `../reproduce-and-fix-issues/references/feature-map.example.md`

在 `.cursor/automations/benny/` 外部创建用户拥有的副本。这些是配置文件，而不是包文件。位置示例：

- 项目配置，例如`.cursor/benny/configuration.yaml`
- 项目功能映射，如`.cursor/benny/feature-map.md`
- 项目路由图，如`.cursor/benny/routing.md`
- 用户配置，例如`~/.config/benny/configuration.yaml`
- 用户功能映射，如`~/.config/benny/feature-map.md`

为自动化可能复现的每个面向用户的功能填写一个功能映射章节，并从用户视角描述。不要冻结映射中的实现细节或当前代码路径。

请勿编辑复制后的示例。包刷新可能会在冲突审查后更新由源包管理的文件，但绝不能触及用户拥有的副本。

当新检出的自动化运行环境需要读取目标存储库中已提交的、不含机密的文件时，首选这些文件。否则，将所需配置值用自己的话写入实际运行的提示。仅当内置 `/automate` 技能确认文件已提交到运行自动化的存储库中后，才引用存储库文件。

对提交的包和配置文件使用稳定的存储库相对路径。切勿从实际运行的自动化中引用插件源目录或插件缓存路径。

<a id="3-fill-the-required-choices"></a>
## 3. 填写所需选项

询问或确认：

- 来源 Slack 通道 ID
- 可选运维或状态频道 ID
- 存储库 URL 和默认分支
- 问题分流身份或 Slack 用户 ID
- 问题跟踪器类型、团队、项目、标签和接收状态
- 跟踪器适配器技能或 MCP 操作
- 可选路由映射路径
- 所需控制技能名称
- 所需的面向用户的功能映射路径
- 状态表情符号字符串
- 拉取请求 URL 格式
- 轮询与工作量预算
- 问题分流、复现、代码工作和媒体审查的模型标识

仅使用用户 Cursor 模型选择器或支持的模型列表中显示的可用模型标识。不要猜测标识，也不要保留私有默认值。

源通道、问题分流身份、存储库、跟踪器适配器、控制技能和功能映射必须是明确的。如果任何所需值不明确，则设置失败。

在保存最终自动化名称、描述和提示包装文本之前，使用 pstack 的 `unslop` 技能。

<a id="4-check-integration-capabilities"></a>
## 4. 检查集成能力

问题分流自动化需要：

- 对配置的源 Slack 通道及其线程的读访问
- 该频道中的线程回复访问
- 报告包含媒体时的附件元数据和文件下载访问权限
- 通过配置的问题跟踪器适配器搜索、读取、创建和更新访问权限

复现自动化需要：

- 对源线程的读访问
- 源通道中的线程回复访问
- 在配置的运维频道中可选的发布和编辑访问权限
- 存储库读取和历史访问
- 可以打开草稿拉取请求的拉取请求操作
- 配置的控制适配器技能

优先选择配置 Cursor Slack 读取和发布操作。可选的 `BENNY_SLACK_BOT_TOKEN` 可以填补有限的能力缺口，例如编辑一条运维状态消息或下载附件。将值存储在机密管理器或环境中，而不是 YAML 中。

不要使用未记录的集成端点。

<a id="5-prepare-the-routing-map"></a>
## 5. 准备路由图

如果用户想要重新分流或负责人 ping：

1. 将 `../triage-issue-reports/references/routing.example.md` 复制到 `.cursor/automations/benny/` 之外。
2. 将每个占位符替换为公共或组织本地值。
3. 默认情况下保持负责人 ping 关闭。
4. 仅允许提醒已配置的功能负责人，或有充分证据确认很可能引入回归的作者。

如果没有配置路由映射，问题分流可以对报告进行分类，但不能猜测目的地或负责人。

<a id="6-verify-the-control-adapter"></a>
## 6. 验证控制适配器

读取`../reproduce-and-fix-issues/references/control-adapter.md`和用户完成的功能映射。

确认指定的技能可以：

- 调出目标应用程序
- 通过真实的 UI 导航每个映射中的功能
- 通过已声明的适配器操作覆盖映射中的状态
- 检查状态而不强制结果
- 捕获屏幕截图
- 开始和停止录屏
- 清理其进程和临时数据

如果缺少任何功能，请禁用复现自动化。它必须按安全默认原则停止，不能声称完成了实际未执行的复现。

<a id="7-prepare-the-live-automations"></a>
## 7. 准备实际运行的自动化

询问这是首次创建还是现有自动化的配置。

从复制后的包中读取 `../../FOR_AGENTS.md` 作为任一路径的主要用户意图源。用它来理解两个触发器、工具、说明、结果和共享规则。

<a id="first-time-creation"></a>
### 首次创建

一次创建一个自动化。

对于每个自动化：

1. 阅读匹配的复制提示模板作为辅助内部源材料。
2. 将 `FOR_AGENTS.md`、完成的 Benny 配置和模板意图转换为完整的自然语言请求。
3. 告诉实际运行的提示读取并遵循 `.cursor/automations/benny/` 下其确切提交的运行指令文件。
4. 使用稳定的存储库相对路径，而不是插件源或缓存路径。不要将运行指令文件内容复制到实际运行的提示中。
5. 阅读并遵循内置的 `automate` 技能。
6. 让 `automate` 发现 Slack 通道、存储库和连接的集成。
7. 让 `automate` 确认复制后的包和任何引用的配置文件已提交到将运行自动化的同一存储库中。
8. 让 `automate` 显示其草稿表，获得批准，询问准备情况，然后打开自动化编辑器。
9. 在开始下一个自动化之前，完成此自动化的编辑器交接。

给 `automate` 这个完整的问题分流意图，从配置中填充：

- 名称 `benny-triage`。
- 每次运行时请阅读并遵循 `.cursor/automations/benny/skills/triage-issue-reports/SKILL.md`。
- 在配置的源 Slack 通道中触发每个新的顶级报告。
- 阅读触发线程并仅在其中回复。
- 使用配置的问题跟踪器集成。
- 分类、检查证据、追踪原因、对问题去重，并仅为明确的新缺陷建单。
- 使用配置的 `[benny:bug]`、`[benny:performance]` 或 `[benny:other]` 标记和可选跟踪器 URL 结束仅在源线程发布的一条结论。
- 切勿发布源频道根消息。

问题分流编辑器交接完成后，给 `automate` 完整的复现和修复意图：

- 名称 `benny-reproduce`。
- 每次运行时请阅读并遵循 `.cursor/automations/benny/skills/reproduce-and-fix-issues/SKILL.md`。
- 在配置的源 Slack 通道中触发相同的新顶级报告。
- 使用配置的存储库和默认分支。
- 阅读源线程并仅在其中回复。
- 包括拉取请求创建和配置的跟踪器、控制适配器和功能映射要求。除非 `automate` 确认同一存储库中已有符合要求且已提交的映射文件，否则需用自己的话写明映射中的用户路径与状态。
- 等待可信的问题分流标记后再采取行动。
- 通过映射的真实 UI 复现精确症状两次并捕获证据。
- 验证现有修复，且不改写已有修复。
- 仅在确认复现后尝试可选的限定范围的修复，然后在证明和检查通过后打开草稿拉取请求。
- 切勿发布源频道根消息。

请勿重复 `automate` 的 Slack、存储库、集成、完整性、身份验证、草稿审查、批准、准备或编辑移交工作。

<a id="existing-automations"></a>
### 现有的自动化

内置的 `automate` 技能仅用于创建。请勿使用它来搜索、检查或更新现有的自动化。

完成配置、路由、控制适配器和功能映射验证。然后向用户提供这个简洁的编辑器清单。

对于现有的问题分流自动化，更新：

- 名称和描述
- 直接指令读取`.cursor/automations/benny/skills/triage-issue-reports/SKILL.md`
- 新的顶级Slack报告触发器和源通道
- Slack 线程读取和回复功能
- 问题跟踪器集成
- 用自己的话写明的问题分流指令、仅线程规则和 Benny 结论标记

对于现有的复现自动化，更新：

- 名称和描述
- 直接指令读取`.cursor/automations/benny/skills/reproduce-and-fix-issues/SKILL.md`
- 匹配 Slack 触发和源通道
- 存储库和默认分支
- Slack 线程读取和回复功能
- 拉取请求操作
- 跟踪器、控制适配器和功能映射要求
- 用自己的话写明的标记等待、证据、验证和限定范围的修复指令

要求用户直接在其自动化编辑器中更新每个现有自动化。请勿创建替代品或重复品。

<a id="creation-boundary"></a>
### 创建边界

切勿直接调用自动化后端服务或后端自动化工具。切勿使用带有草稿字段的浏览器 URL。切勿构建或打开 Cursor 协议深层链接。对于新的自动化，唯一的完成路径是内置 `automate` 技能的经过审查的自动化编辑器移交。

在编辑器保存后线程安全测试通过之前，请勿启用任一自动化。

<a id="8-test-thread-safety"></a>
## 8.测试线程安全

使用测试通道或无害的测试报告。

在测试之前，请确认目标存储库的 `.cursor/settings.json`、`.cursor/automations/benny/` 以及每个引用的不含机密的配置文件都已提交到自动化检出的代码所使用的分支上。确认两个实际运行的提示都指向其确切的已提交运行指令文件。如果任何检查失败，请停止。告诉用户尚无法启用自动化。

验证：

1. 问题分流存储根 `thread_ts` 并发布一个结论作为回复。
2. 该结论包含一个已配置的标记。
3. 复现仅接受来自配置的问题分流身份的标记。
4. 复现保持相同的不可变源坐标。
5. 不出现源频道根消息。
6. 委派工作人员无法使用任何 Slack 写入操作。
7. 缺少坐标、根消息被删除或预检失败时，不发布任何消息，也不创建跟踪器问题。

仅在所有七项检查均通过后才启用正常流量。
