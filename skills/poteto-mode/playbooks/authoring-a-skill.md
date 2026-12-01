<a id="authoring-or-modifying-a-skill"></a>
### 编写或修改技能

**您负责技能的表达风格。**

1. 使用技能编写工具：Cursor 内置的 **create-skill**，或其他运行环境中的 Anthropic `skill-creator`。两者都没有时，遵循 agentskills.io 的 Agent Skills 格式。
2. 验证技能：frontmatter 包含 `name` 和 `description`，引用文件存在，跨技能链接可解析。
3. 对结构性要求编写测试用例；主观要求则跳过测试。
4. 运行**创建 PR**操作手册。

拿不准时就删。只保留会影响决策的文字。直接要求执行，省略理由；只有规则缺少解释会令人困惑时才说明原因。语气与适用范围相称。按照 **encode-lessons-in-structure** 原则技能，指向结构性依据（类型、README、配置）。通过路径将工作委派给其他技能，不重复其内容。对于经常遇到却尚未纳入技能的工作流，提出新技能建议。

**回复：** 技能概要、关键设计决策、验证说明。
