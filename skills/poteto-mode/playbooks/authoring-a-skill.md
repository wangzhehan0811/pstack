<a id="authoring-or-modifying-a-skill"></a>
### 创作或修改技能

**你拥有该技能的声音。**

1. 使用您的技能创作技能：Cursor（内置）中的 **create-skill**，或其他地方的 Anthropic 的 `skill-creator`。两者都没有，请遵循 agentskills.io 中的 Agent Skills 格式。
2. 验证技能：frontmatter 有 `name` 和 `description`，引用的文件存在，跨技能链接解析。
3. 测试用例是否具有结构性。如果是主观的，请跳过。
4. 运行**打开 PR**。

如有疑问，请删除。只保留改变决定的文字表达。告诉它执行该操作并跳过原因。仅当规则在没有规则的情况下令人困惑时才进行解释。将语气与范围相匹配。根据 **encode-lessons-in-struct** 原则技能指出结构源（类型、自述文件、配置）。通过路径委派给其他技能。不要重述。您不断点击但未被捕获的工作流程 → 提出一项新技能。

**回复：** 技能总结、关键设计决策、验证说明。
