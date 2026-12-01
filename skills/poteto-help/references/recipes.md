<a id="prompts-worth-copying"></a>
# 值得复制的提示

替换为真实路径、技能和完成检查。非正式用语有效。

<a id="understand"></a>
## 了解

- `/poteto-mode 阅读 <thread>，用自己的话通俗地重述根本问题。`
- `/in-your-own-words <冗长或杂乱的请求>`
- `/sharpen <准备发送的提示>`
- `/poteto-mode 调查 <symptom> 的原因，说明已知事实、使用的数据和最合理的假设，暂时不要修改代码。`
- `先用 /how 理解 <subsystem>，再用 /why 查明它最近出错的原因。`
- `/recall 回顾我上周关于 <topic> 的工作，然后阅读 <issue>。`
- `/teach 解释为什么采用当前实现，而不是 <other way>，做了哪些取舍？`
- `/poteto-mode 接手此分支，阅读决策日志，确认已完成的工作并继续，不要重复已完成的部分。`

<a id="build"></a>
## 构建

- 错误：`/poteto-mode 处理 <symptom>：先复现，再修复并验证。`
- 应用程序中的错误：`/poteto-mode 使用 /verify-<app> 复现问题；若在 main 上也能复现，就修复并提供视频证据。`
- 廉价测试的错误：`/poteto-mode 先复现 <bug>。若有成本较低的测试路径，就用 /tdd 编写测试，再修复并重跑。`
- 功能：`/poteto-mode 添加 <behavior>，保持 <current output> 逐字节一致，并验证两种形式。`
- 重构：`/poteto-mode 将 <code> 移入同一模块，保持行为不变。先记录当前输出，再证明修改后输出一致。`
- 性能：`/poteto-mode 在 <fixture> 上执行 <operation> 耗时 <time>。追踪并修复测得的原因，展示前后对比。`

<a id="design-and-plan"></a>
## 设计与规划

- `/poteto-mode 为 <feature> 制作几个方案原型，提供截图或视频供我比较。`
- `/poteto-mode 我们需要 <feature>。先用 /architect 设计，再用原型回答未决问题，等我评审后继续。`
- `/poteto-mode 先编写使用 <new package> 的教程，再用 /teach 解释它为什么优于现有方案。`
- `请用 /arena 对本对话和当前方案提供独立意见。`
- `/poteto-mode 将此设计拆成计划，用小而可验证的 PR 交付，每个 PR 都包含自己的验证步骤。`
- `/poteto-mode 规划将 <library> 迁移到 <target>，拆成可验证的小 PR。结果必须与原版完全一致，包括原有缺陷。`

<a id="review-and-ship"></a>
## 审核并交付

- `/interrogate 带着质疑审查整个分支，暂不修改。只报告真实缺陷或回归，不挑无关细节。` 也请阅读舍弃发现列表。
- `/create-formal-verification-skill 证明 <module> 中的 <property> 即使在 <steps> 交错执行或重试时仍成立。` 合并或重构该代码后：`/maintain-formal-verification-skill`。
- `/swarm 按各自的检查脚本验证 <dir> 下每个包，每个包由一名执行者负责，最后汇总为一份报告。`
- `/poteto-mode 创建 PR，提交保持小而有序，并在描述中提供证据。`
- `/poteto-mode 跟进此 PR，直到检查通过。` 仅用于状态：`/poteto-mode 查看 PR <number>，还有哪些未完成事项？`
- `/poteto-mode 合并此 PR 堆叠。`

<a id="away-and-back"></a>
## 离开和回来

- `/poteto-mode 我要休息了。在基于 <base> 的新工作树中完成 <goal>，以 <checks> 通过为完成条件。保留决策日志，提交前无需询问；使用 /loop 持续执行直到完成。若数小时后仍确实无法推进，停止并写明原因。`
- `/show-me-your-work 汇报你昨晚完成的工作。` 首先阅读其“注意”部分。
- `/ketchup` 会汇总本对话自你上次发言以来的进展，并列出所有等待你决定的事项。
- `/poteto-mode 全自动处理此队列，各事项相互独立。`
- `/poteto-mode 自动完成这些修改，但不要合并，我会自行合并。`
- `/reflect 记录本次经验，避免下一次重复问题。` 仅批准更改未来决策的编辑。
- `/bro` 用简单的语言重述了最后的回复。
