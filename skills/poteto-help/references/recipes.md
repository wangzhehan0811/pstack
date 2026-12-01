<a id="prompts-worth-copying"></a>
# 值得复制的提示

交换真实的路径、技能和完成的检查。非正式用语有效。

<a id="understand"></a>
## 了解

- `/poteto-mode read <thread>. restate the underlying issue in your own words, in plain english.`
- `/in-your-own-words <long or messy ask>`
- `/sharpen <the prompt you're about to send>`
- `/poteto-mode investigate why <symptom>. give me what we know, what data you used, and your best hypotheses. don't change any code yet.`
- `use /how to understand <subsystem>. then use /why to find out why it broke recently.`
- `/recall my work on <topic> from last week, then read <issue>.`
- `/teach me why you implemented it this way and not <other way>. what did you trade off?`
- `/poteto-mode take over this branch. read the decision log, find what's done, and continue. don't redo finished work.`

<a id="build"></a>
## 构建

- 错误：`/poteto-mode <symptom>. repro first, then fix and verify.`
- 应用程序中的错误：`/poteto-mode repro this with /verify-<app>. if it repros on main, fix it and show me a video as proof.`
- 廉价测试的错误：`/poteto-mode repro <bug> first. if there's a cheap test path, /tdd it. then fix and rerun.`
- 特征：`/poteto-mode add <behavior>. <current output> stays byte-identical. verify both.`
- 重构：`/poteto-mode move <code> into one module, zero behavior change. record the current output first and prove it's unchanged after.`
- 性能：`/poteto-mode <operation> takes <time> on <fixture>. trace it, fix the measured cause, show me before and after.`

<a id="design-and-plan"></a>
## 设计与规划

- `/poteto-mode prototype a few options for <feature>. take screenshots or videos for me to compare.`
- `/poteto-mode we need <feature>. /architect it first, and answer open questions with prototypes. let me review before proceeding.`
- `/poteto-mode write a tutorial for how i would use <new package> first. then /teach me why it beats the current one.`
- `ask /arena for a second opinion on this thread and our approach.`
- `/poteto-mode turn this design into a plan. small verifiable PRs, each with its own verification steps.`
- `/poteto-mode plan the migration of <library> to <target>. small verifiable PRs. the result must match the original exactly, bugs included.`

<a id="review-and-ship"></a>
## 审核并交付

- `/interrogate the whole branch, but skeptically. don't change anything yet. no nitpicks unless it's a real bug or regression.` 也请阅读已删除列表。
- `/create-formal-verification-skill prove <property> holds in <module>, even when <steps> interleave or retry.` 合并或重构该代码后：`/maintain-formal-verification-skill`。
- `/swarm check every package under <dir> against its check script. one worker per package. one report.`
- `/poteto-mode open the pr. small ordered commits, evidence in the description.`
- `/poteto-mode babysit this pr. get it green.` 仅用于状态：`/poteto-mode check on pr <number>. anything outstanding?`
- `/poteto-mode land the stack.`

<a id="away-and-back"></a>
## 离开和回来

- `/poteto-mode im going to bed. <goal> in a fresh worktree off <base>. done means <checks>. keep a decision log. don't ask me before committing. /loop until done. if you're truly stuck after a few hours, stop and write up why.`
- `/show-me-your-work catch me up on what you did last night.` 首先阅读其注意部分。
- `/ketchup` 会汇总本对话自你上次发言以来的进展，并列出所有等待你决定的事项。
- `/poteto-mode full autopilot on this queue. each item is independent.`
- `/poteto-mode autopilot these changes, but don't merge. i'll land them.`
- `/reflect capture what we learned so the next run doesn't repeat it.` 仅批准更改未来决策的编辑。
- `/bro` 用简单的语言重述了最后的回复。
