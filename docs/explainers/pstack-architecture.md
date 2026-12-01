---
title: pstack 架构与设计说明
date: 2026-12-01
input_shape: concept
subject: pstack 0.15.50 的现有架构，源码快照 41588605fb08ea6fa291d7b8185a77b165224d5b
---

# pstack 架构与设计说明

pstack 是一个以 Skill 为核心的工程工作流知识包。宿主 Agent 读取技能、原则和操作手册，再调用自己的工具执行任务；仓库中的可执行程序主要承担 PR 状态监听、形式化模型检查与证明图表生成。理解这两部分的边界，是理解整个项目的关键。

本文面向需要了解、维护或扩展本项目的工程师。内容描述当前实现，不是下一代架构方案。依据为插件版本 `0.15.50`、源码提交 `41588605fb08ea6fa291d7b8185a77b165224d5b`。其中，工作流约定来自 Markdown；程序行为来自 TypeScript、Python、Shell 和 Lean 源码及相关测试。没有把规则文本直接视为已由运行时强制保证的行为。

## 1. 总体架构

实线表示程序调用、工具操作或结果输出；虚线表示宿主加载的指令或外部自动化触发。图中的“24 项原则”是 59 份顶层 Skill 的子集，不是额外的 24 份 Skill。

```mermaid
flowchart TB
    HOST["宿主 Agent<br/>运行在 IDE 或 CLI 中"]
    subgraph PACKAGE["pstack 声明式工程知识包"]
        direction LR
        ROUTE["poteto-mode 与技能库<br/>59 份 Skill · 22 份操作手册"]
        POLICY["行为与模型约定<br/>24 项原则 · 角色配置 · 子代理说明"]
        BENNY["Benny 自动化源包<br/>按需安装到 Cursor 目标仓库"]
    end
    ROUTE -. "读取与遵循" .-> HOST
    POLICY -. "约束执行方式" .-> HOST
    BENNY -. "外部自动化触发" .-> HOST
    subgraph EXEC["实际执行能力"]
        direction LR
        WATCH["watch-pr CLI<br/>PR 状态读取与决策"]
        STATE["statechart CLI<br/>模型检查与证明编译"]
        TOOLS["宿主提供的工具<br/>Git · UI · Shell · MCP"]
    end
    HOST --> WATCH
    HOST --> STATE
    HOST --> TOOLS
    WATCH --> GH["GitHub<br/>经 gh 读取 PR、检查与讨论"]
    STATE --> FORMAL["形式化工具链<br/>Java / TLC · Lean / Lake"]
    TOOLS --> APP["目标代码库与应用<br/>编辑、测试和真实行为验证"]
    TOOLS --> GH
    WATCH --> OUT["交付物<br/>代码与 PR · 判定结果 · 图表与报告"]
    STATE --> OUT
    APP --> OUT
    classDef host fill:#17324d,color:#fff,stroke:#17324d
    classDef declarative fill:#eef3fa,color:#17324d,stroke:#92a9c0
    classDef tool fill:#e9f4ef,color:#204e3c,stroke:#8bb6a2
    class HOST host
    class ROUTE,POLICY,BENNY declarative
    class WATCH,STATE,TOOLS tool
```

架构图的可编辑源文件为 [system.mmd](assets/pstack-architecture/system.mmd)，图形版本为 [SVG](assets/pstack-architecture/system.svg) 和 [PNG](assets/pstack-architecture/system.png)。

### 1.1 系统边界

| 边界 | 仓库提供的内容 | 依赖宿主或外部环境的内容 |
|---|---|---|
| 工作流 | 技能说明、任务路由、操作步骤、角色和验证约定 | 指令解释、子代理调度、上下文管理、工具权限 |
| 代码交付 | PR 创建、跟进、交付等操作手册 | Git、代码托管 CLI、真实应用控制及操作者授权 |
| PR 监听 | GitHub Reader、快照、决策、队列和结果渲染 | 已配置的 `gh`、Git 和 GitHub 返回的事实 |
| 形式化可视化 | 输入解析、IR、图分析、证明分析、输出和进程清理 | Java/TLC、Lean/Lake、相关项目及必要下载能力 |
| 自动化 | Benny 安装说明、配置模板和两阶段流程约定 | Cursor Automations、Slack、问题跟踪器、应用控制适配器 |

插件清单只注册 `skills/` 和 `agents/` 等资源，没有实现一个统一的后台工作流服务。Benny 也不是仓库安装后自动启动的服务。源码证据：[插件清单][E1]、[路由与运行环境映射][E2]、[Benny 安装入口][E9]。

## 2. 模块划分与目录

| 模块 | 主要位置 | 职责 |
|---|---|---|
| 插件发布描述 | `plugin.json`、`.cursor-plugin/plugin.json` | 包名、版本、作者，以及 Cursor 的技能和代理目录 |
| 工程路由 | `skills/poteto-mode/SKILL.md`、`playbooks/` | 将目标匹配到调查、设计、开发、评审、验证和交付流程 |
| 能力与原则 | `skills/*/SKILL.md`、`skills/principle-*/` | 提供专项工作步骤与跨任务工程规则 |
| 子代理说明 | `agents/`、`skills/poteto-mode/worker.md` | 定义受委派角色及其需要继承的工作约定 |
| PR 监听 | `skills/poteto-mode/scripts/watch-pr/` | 将 GitHub 事实转换为等待、阻断、就绪或队列完成等结果 |
| 状态图与证明编译 | `skills/statechart/scripts/` | 支持 TLA+/TLC 与 Lean 两条分析和可视化链路 |
| 工作记录与审计 | `skills/show-me-your-work/`、`worktree-audit.sh` | 提供决策日志约定、TSV 追加工具和只读工作树审计 |
| 可选自动化 | `automations/benny/` | 为 Slack 问题报告准备分流、复现和限定范围修复流程 |
| 多宿主与镜像维护 | `docs/harness/`、`mirror-assets/codex-policy.py`、`MIRROR.md` | 映射宿主能力、生成 Codex 显式调用策略、说明上游同步方式 |

按该源码快照统计：顶层 Skill 共 59 份，其中 24 份原则 Skill；操作手册共 22 份；根目录代理说明 2 份。Benny 的 3 份内部 Skill 位于独立源包，不计入顶层 59 份。58 份顶层 Skill 带显式调用标记，`setup-pstack` 是该标记之外的一份；这描述包内配置，不证明某个 IDE 已完成安装或加载。

## 3. 声明式协调层

### 3.1 入口与路由

`poteto-mode` 定义路由和总体工作方式。接收请求的父对话负责选择操作手册、维护待办列表、启动受委派任务和交还最终结果。操作手册是宿主 Agent 需要遵循的流程说明，不是 TypeScript 中的自动执行状态机。

例如，缺陷修复会要求先复现，再定位根因、修复和验证；创建 PR 的操作手册规定工作树、提交组织和 PR 描述；PR 跟进与合并交付是分开的流程。仅创建 PR 不会自动开始跟进，仅被监听器判定为就绪也不代表已获合并授权。证据：[路由入口][E2]、[创建 PR][E3]、[PR 跟进][E4]、[交付][E5]。

### 3.2 三种不同的并行模式

| 模式 | 分派方式 | 汇总方式 |
|---|---|---|
| `swarm` | 将独立分片交给多名执行者，或按事先声明的规则竞速 | 收齐必需分片，汇总 `PASS`、`ISSUES`、`BLOCKED` 与证据，说明覆盖缺口 |
| `arena` | 多名候选执行者完成同一任务 | 交叉评审，选择基础方案，再整合其他方案的优点并验证 |
| `interrogate` | 多个审查者独立尝试证伪当前变更 | 只保留能用实际执行证明的问题，同时说明排除项 |

这些模式由技能文本定义，并通过宿主的子代理能力落实；它们没有共享的本仓库任务队列服务。独立工作树或输出目录用于减少并发写入冲突。证据：[swarm][E6]、[arena][E7]、[interrogate][E8]。

### 3.3 模型配置与宿主适配

角色配置将编码、判断、并行执行和评审等角色映射到模型。Cursor、Claude Code 与其他宿主使用不同配置路径；`auto`、`inherit-parent` 表示省略子代理的模型参数，继承父对话模型。具体模型可用性由宿主决定。

`agents/poteto-agent.md` 为受委派代理提供进入完整 `poteto-mode` 说明的路径。`docs/harness/claude-code.md` 及运行环境映射处理工具名、参数、目录和不支持的能力。文档中的跨宿主映射是适配约定，本次没有逐一执行各宿主的安装验收。

## 4. watch-pr：事实读取与决策分离

```mermaid
flowchart LR
    ENTRY["Bun 启动器与 bootstrap"] --> CLI["CLI<br/>参数和上下文"]
    CLI --> RUNNER["运行模式<br/>single / stack / queued-stack"]
    RUNNER --> READER["GitHubReader<br/>git 与 gh 查询"]
    READER --> SNAP["PrSnapshot<br/>事实、检查、讨论"]
    SNAP --> POLICY["Policy<br/>门禁、前沿、等待与终态"]
    POLICY --> VERDICT["Verdict<br/>结构化判定与退出码"]
    VERDICT --> RENDER["JSON / pretty<br/>标准输出"]
    POLICY -->|"继续等待或全量扫描"| RUNNER
```

### 4.1 调用链与数据

1. 无扩展名的 `watch-pr` 使用 Bun 启动，先调用 `ensureDependenciesInstalled()`；依赖缓存键由 `package.json` 与 `bun.lock` 生成，必要时冻结安装后重启自身。
2. `cli.ts` 用 Commander 解析参数，解析仓库与 PR 上下文，并构造 Reader、时钟和输出依赖。
3. `GhGitHubReader` 通过子进程调用 `git` 和 `gh`。检查数据优先使用 `gh pr checks`，必要时回退到 GraphQL；评审讨论分页读取。
4. `readSnapshot()` 形成 `PrSnapshot`。已关闭或已合并的 PR 使用对应终态，开放 PR 再组合检查、讨论、当前提交和合并状态。
5. policy 生成 `Verdict`；renderer 输出 JSON 或便于阅读的文本。轮询期间的 JSON 输出可包含多行进度事件，最终再输出终态。

核心数据边界是 `PrContext → PullRequestFacts / CheckRead / ReviewThread → PrSnapshot → Verdict`。Reader 隔离外部格式，policy 处理判断，renderer 处理展示；测试通过可注入 Reader 和时钟隔离外部依赖。证据：[类型定义][E10]、[CLI][E11]、[Reader][E12]、[policy][E13]。

### 4.2 模式和状态

| 模式 | 行为 |
|---|---|
| `single` | 持续读取单个 PR，遇到阻断、就绪、合并或超时等条件结束 |
| `stack` | 初始化时发现堆叠关系，随后读取这些 PR，并按阻断类型优先汇总；不是每轮自动扩展 PR 集合 |
| `queued-stack` | 固定队列顺序，周期性全量扫描未合并项，在两次扫描之间轮询当前前沿；可输出 `QUEUE`、`STATUS`、`WAITING`、`ADVANCE`、`COMPLETE` 等事件 |
| `--status-only` | 读取一次状态并返回，不进入持续等待流程；成功返回状态不等于所有门禁已通过 |

单 PR 的主要判断顺序为冲突、未解决讨论、CI 或 GitHub 拒绝、其他合并门槛，再判断等待或就绪。`--allow-draft` 影响草稿门槛。堆叠判断先按阻断类别，再按 PR 顺序选择问题；队列还维护扫描进度和前沿。

默认轮询间隔为 60 秒，全量扫描间隔为 300 秒，超时默认为 0（不设置时限），连续查询错误预算为 5。可重试查询失败会指数退避，上限 300 秒；成功查询会重置连续错误计数。只对实现明确归类的查询错误应用该策略，其他异常不能一概视为已转换为标准判定。

### 4.3 输出与权限边界

退出码包括：正常判定或状态查询成功为 0；冲突 2；评审讨论 3；检查失败或 GitHub 拒绝 4；超时 5；合并门槛 6；状态查询失败 7；参数错误 64。0 的含义必须结合 `mode` 和判定类型解读。

`watch-pr` 本身读取 GitHub 状态，不执行代码修复、审批或合并。宿主执行操作手册时，才可能调用其他工具实施这些动作。GitHub 元数据判定为就绪，也不能代替真实应用行为验证。

## 5. statechart：两条编译链路与进程治理

```mermaid
flowchart TB
    CLI["launcher → CLI<br/>参数与输出目录校验"] --> WORKER["独立 worker<br/>分派输入类型"]
    WORKER --> TLA["TLA+ 分支<br/>Java / SANY / TLC"]
    WORKER --> LEAN["Lean 分支<br/>工具链 / Lake / Extract.lean"]
    TLA --> GRAPH["TLA IR<br/>Graph / CheckResult / 反例"]
    LEAN --> FACTS["Lean IR<br/>Facts / Script / 证明目标"]
    GRAPH --> TP["纯 TypeScript passes<br/>路径、标签、区域与循环检查"]
    FACTS --> LP["纯 TypeScript passes<br/>依赖、信任、证明块与展示预算"]
    TP --> BACKEND["图表与报告后端"]
    LP --> BACKEND
    BACKEND --> STAGE["暂存目录完成标记"]
    STAGE --> PUBLISH["父进程确认 0 或 1 后<br/>原子发布到新或空目录"]
    CLI -. "监督与清理" .-> JANITOR["janitor / killGroup<br/>信号、子进程组和临时文件"]
    JANITOR -.-> WORKER
```

### 5.1 通用执行外壳

POSIX launcher 按顺序选择合格的 Node、Bun 或 Deno。CLI 根据第一个位置参数是否以 `.lean` 结尾选择分支，并拒绝不匹配的选项和非空输出目录。

父进程创建输出暂存目录和系统临时工作目录，再启动独立 worker 与清理进程。worker 成功生成所有文件后将草稿目录改名为完成目录；父进程只在退出码为 0 或 1 且完成目录存在时发布结果。异常或中断不会按正常结果发布，相关进程组和临时资源有专门清理路径。这是结果完整性机制，不是对目标规格或用户视图代码的安全沙箱。证据：[CLI 与发布][E14]、[worker][E15]、[janitor][E16]。

### 5.2 TLA+/TLC 分支

输入为 `.tla` 规格、TLC 配置和可选 JavaScript 视图。IO 层负责解析配置、运行 SANY/TLC、收集结果；前端将输出解析为规则、状态、转移和反例。纯转换层执行遍历、反例路径、标签、区域一致性、循环检查和层次提升，后端生成图表及报告。

主要 IR 包括 `Value / Vars`、`Rule`、`Graph`、`Bug / Lasso` 和 `CheckResult`。TLC 输出并不是直接作为 Mermaid 输出；两者之间存在明确的解析、分析和投影阶段。

源码固定 TLC `1.7.4` 及校验值，并定义 Java 获取路径；也接受 `TLA2TOOLS`、`JAVA` 显式指定工具。图展示阈值为 500 个状态，有界重跑阈值为 100000 个状态；超出完整展示能力时可能退回反例路径图，不能把图中节点数当作完整状态空间大小。证据：[IO 与工具链][E17]、[IR][E18]、[TLA pipeline][E19]。

### 5.3 Lean 分支

输入为 `.lean` 文件、目标声明和可选视图。运行层解析项目与 `lean-toolchain`，使用已核验工具链；Lake 项目先取得 setup 信息，再运行 `Extract.lean`。提取结果经过 schema 解析，形成声明、依赖、公理、目标、假设、步骤和诊断等 `Facts`。

Lean 使用独立于 TLA 的 IR 与 pipeline：依赖收缩、公理检查、信任分析、视图、传递边消减、预算控制和引理图；存在证明脚本时，再执行归属分析、证明树检查、块构造、标注、内联、折叠和证明图生成。这里的“同类分层”不意味着两个分支共用同一个 IR。

当前支持版本固定为 Lean `v4.34.1`。源码中的展示预算包括 60 个引理节点、40 个证明块，以及块内行数和假设数限制；这些是展示约束，不等于证明搜索范围。使用非标准公理、本机计算或未完成证明等信任问题会影响审计判定。证据：[Lean 提取运行层][E20]、[Lean IR][E21]、[Lean pipeline][E22]。

### 5.4 输出契约

| 分支 | 主要输出 | 条件 |
|---|---|---|
| TLA+ | `report.md`、`tlc.out`，通常还有 `chart.mmd` | 图表不能形成时可能没有 `chart.mmd`；部分未画入图的失败规则另有 `tlc-<rule>.out` |
| Lean | `report.md`、`lemmas.mmd`、`facts.json` | 有可用证明流程时另生成 `proof.mmd` |

共同退出约定：0 表示检查通过或证明审计无发现；1 表示规则违反或证明审计发现；2 表示工具或检查错误；SIGINT/SIGTERM 对应 130/143。只有正常判定的 0、1 路径发布输出。验证结论受规格、模型、工具版本、输入和信任边界约束，不自动证明真实产品正确。

## 6. Benny：可选的外部自动化接入

```mermaid
flowchart LR
    TRIGGER["Cursor Automations<br/>Slack 源线程事件"] --> TRIAGE["分流协调者<br/>分类、查重、按需建单"]
    TRIAGE --> MARK["可信线程内标记<br/>bug / performance / other"]
    MARK --> GATE{"作者、线程、标记<br/>配置与认领条件有效？"}
    GATE -->|"否"| STOP["静默停止或记录阻塞"]
    GATE -->|"是"| PATH{"已有修复？"}
    PATH -->|"是"| VERIFY["验证基线与修补版本<br/>不改写已有修复"]
    PATH -->|"否"| REPRO["真实 UI 复现两次<br/>证据与异议窗口"]
    REPRO -->|"修复门槛通过"| FIX["限定范围修复<br/>前后行为证据"]
    REPRO -->|"门槛不足"| STOP
    FIX --> DRAFT["草稿 PR<br/>不合并、不部署"]
```

包内有三个内部 Skill：安装、问题分流、复现与修复；配置的是两个自动化流程。安装流程将源包复制到目标仓库的 `.cursor/automations/benny/`，用户配置与机密位于包外。

源通道和根线程坐标在入口冻结。分流结果由受信身份在源线程中写入指定标记，复现流程核对作者、线程和标记后才继续。已有修复进入验证分支，有人已认领则停止；没有确认复现、缺少控制能力或配置不明确时，不进入修复。新修复还需要异议窗口、根因、工作量与风险预算、真实 UI 前后证据等条件。

协调者负责外部消息和最终交付。委派分析者只读，不能获得 Slack 凭证或写操作；需要编辑的工作者也必须满足隔离约束。最终仅创建草稿 PR。以上是源包给宿主和适配器的执行要求，隔离是否实际成立需要安装时核实，不能仅凭提示文字保证。证据：[Benny 源包][E9]、[分流][E23]、[复现与修复][E24]。

## 7. 状态、持久化与副作用

| 状态或产物 | 归属 | 持久化方式 |
|---|---|---|
| 对话上下文、待办和子代理状态 | 宿主 | 由宿主保存，不由 pstack 提供统一存储 |
| 角色到模型的配置 | 用户或目标项目 | 对应宿主配置文件 |
| 代码、工作树、提交、PR | 目标代码库与托管平台 | Git、工作树及平台自身状态 |
| watch-pr 队列、快照和前沿 | 单次监听进程 | 运行时内存；不提供持久化检查点或跨进程恢复 |
| 依赖安装键 | poteto-mode 工具目录 | 本地缓存文件，不是业务任务状态 |
| statechart 临时状态 | 父进程、worker、janitor | 临时目录；结果在完整完成后发布 |
| 决策记录 | 工作任务 | TSV 日志及证据路径；是否提交取决于工作约定 |
| Benny 消息、问题、PR | 配置的外部服务 | Slack、问题跟踪器和代码托管平台 |

因此，状态恢复不能统一理解成“重启 pstack 服务”。代码交付依赖 Git 与宿主记录，PR 监听重启会重新读取外部事实，形式化工具依赖重新运行或保留的结果，Benny 则依赖源线程及外部配置。

## 8. 关键设计取舍

下表中的“收益与代价”是依据实现所作的分析，不作为作者历史决策记录。

| 设计 | 收益 | 代价与边界 |
|---|---|---|
| 用 Markdown 表达工作流 | 便于阅读、编辑和跨宿主移植 | 行为取决于宿主是否正确加载、理解并执行；不是程序级强制门禁 |
| 专项 CLI 提供确定性能力 | PR 判定和图表编译有明确数据结构与测试入口 | 仍需外部认证、工具链及可执行文件 |
| watch-pr 分离 Reader、policy、renderer | 外部格式、判断和展示可以独立验证 | 外部事实不完整、异常或滞后会影响结论；要区分状态结果与就绪证明 |
| statechart 分离 IO 与纯转换 | 分析阶段可重放、可单测，依赖边界清晰 | IR 和 passes 较多，需要沿输入、IR、输出逐层理解 |
| 输出暂存与原子发布 | 减少中断时残留半成品的风险 | 不能代替输入可信度或应用行为验证 |
| 由宿主组合并行任务 | 可使用多种模型和不同宿主能力 | 并发隔离、权限、成本和失败恢复需要宿主落实 |

## 9. 安全与可验证性边界

- **指令不是隔离机制。** 只读、禁止发消息和独立工作树等要求需要工具权限与环境支持。
- **视图不是数据文件。** statechart 的自定义视图会作为代码加载，应只使用可信模块；临时 worker 的存在不构成安全执行未知代码的保证。
- **PR 就绪不是合并授权。** 监听器判定、真实行为验证、操作者授权和代码托管平台的审批规则是不同层次。
- **图表不是整个系统的证明。** TLA 模型、Lean 目标、外部依赖和展示预算都限定了解读范围。
- **回放不是在线验收。** 本地录制结果的重放证明输出契约，不证明当前 GitHub、TLC、Lean 或目标应用的真实环境已经验收。
- **镜像适配需要维护。** Codex 调用策略是由脚本生成的包配置；跨宿主映射及上游同步仍需持续校验。[维护脚本][E25]、[同步说明][E26]。

## 10. 阅读与扩展路径

| 目标 | 建议阅读顺序 |
|---|---|
| 理解工程工作流 | 插件清单 → poteto-mode → 对应 playbook → 专项 Skill → worker/模型配置 |
| 新增一项专项能力 | 同类 Skill 的说明及引用关系 → 新 Skill → 必要的调用策略与文档；是否需要脚本由能力性质决定 |
| 修改 PR 判断 | `types.ts` → `github.ts` → `policy.ts` → `cli.ts`/`render.ts` → 对应测试 |
| 修改 TLA 图表 | `run.ts` → `frontends/` → `ir.ts` → `passes/`、`pipeline.ts` → `backends/` |
| 修改 Lean 证明展示 | `Extract.lean`/`lean/run.ts` → `lean/ir.ts` → `lean/passes/` → `lean/pipeline.ts`/`backends/` |
| 接入问题自动化 | Benny 安装说明 → 包外配置 → 路由和控制适配器 → 无害测试报告与线程检查 |

增加新的真实程序能力时，应保留“边界解析 → 领域数据 → 纯判断或转换 → 输出”的现有分层。这里是对现有结构的延续建议，不代表仓库已经具备新的插件 API、远程任务服务或持久化调度系统。

## 11. 本次核验与未覆盖项

本次读取固定源码、关键类型、调用点与相关测试，核对包内数量和目录，并检查架构图与文档引用。新执行的检查如下，不复用上一轮任务的测试结果。

| 检查 | 结果 | 证明范围 |
|---|---|---|
| watch-pr 现有本地测试 | 56 项通过 | 参数、Reader 解析、policy、队列与输出契约 |
| statechart 依赖边界测试 | 5 项通过 | IR、passes、pipeline、前后端的运行时依赖约束 |
| Lean 样例重放 | 10 项通过 | 固定输入下的报告、图表、事实文件和退出码 |

合计 71 项通过。另对本文 Mermaid 图执行语法解析与实际渲染，并检查文档的本地链接。

本次没有连接真实 GitHub 读取 PR，没有启动 Slack 自动化，没有安装或执行真实 TLC/Lean 工具链，也没有在各 IDE 中完成插件安装验收。关于跨宿主、自动化和权限隔离的描述，明确止于源码和操作约定所能支持的范围。

## 12. 源码索引

文中链接使用仓库相对路径，方便随项目阅读；事实基准固定为本文开头列出的提交。关键实现与测试位置如下。

| 主题 | 入口与关键实现 | 对应测试或辅助资料 |
|---|---|---|
| 包、路由与适配 | [插件清单][E1]、[poteto-mode][E2]、[模型设置][E27] | [Claude Code 适配说明][E28]、[子代理][E29] |
| PR 监听 | [CLI][E11]、[Reader][E12]、[policy][E13]、[renderer][E30] | [CLI 测试][E31]、[GitHub 测试][E32]、[policy 测试][E33] |
| TLA 分析 | [进程入口][E14]、[IO][E17]、[pipeline][E19] | [依赖边界与编译测试][E34]、[CLI 与重放测试][E35] |
| Lean 分析 | [提取运行层][E20]、[IR][E21]、[pipeline][E22] | [重放测试][E36]、[真实工具链测试][E37] |
| 自动化 | [源包][E9]、[分流][E23]、[复现与修复][E24] | [外部控制适配器要求][E38] |
| 镜像维护 | [Codex 策略生成][E25]、[同步说明][E26] | [同步日志][E39] |

[E1]: ../../.cursor-plugin/plugin.json
[E2]: ../../skills/poteto-mode/SKILL.md
[E3]: ../../skills/poteto-mode/playbooks/opening-a-pr.md
[E4]: ../../skills/poteto-mode/playbooks/babysit.md
[E5]: ../../skills/poteto-mode/playbooks/shipping.md
[E6]: ../../skills/swarm/SKILL.md
[E7]: ../../skills/arena/SKILL.md
[E8]: ../../skills/interrogate/SKILL.md
[E9]: ../../automations/benny/README.md
[E10]: ../../skills/poteto-mode/scripts/watch-pr/types.ts
[E11]: ../../skills/poteto-mode/scripts/watch-pr/cli.ts
[E12]: ../../skills/poteto-mode/scripts/watch-pr/github.ts
[E13]: ../../skills/poteto-mode/scripts/watch-pr/policy.ts
[E14]: ../../skills/statechart/scripts/statechart.ts
[E15]: ../../skills/statechart/scripts/worker.ts
[E16]: ../../skills/statechart/scripts/janitor.ts
[E17]: ../../skills/statechart/scripts/run.ts
[E18]: ../../skills/statechart/scripts/ir.ts
[E19]: ../../skills/statechart/scripts/pipeline.ts
[E20]: ../../skills/statechart/scripts/lean/run.ts
[E21]: ../../skills/statechart/scripts/lean/ir.ts
[E22]: ../../skills/statechart/scripts/lean/pipeline.ts
[E23]: ../../automations/benny/skills/triage-issue-reports/SKILL.md
[E24]: ../../automations/benny/skills/reproduce-and-fix-issues/SKILL.md
[E25]: ../../mirror-assets/codex-policy.py
[E26]: ../../MIRROR.md
[E27]: ../../skills/setup-pstack/SKILL.md
[E28]: ../harness/claude-code.md
[E29]: ../../agents/poteto-agent.md
[E30]: ../../skills/poteto-mode/scripts/watch-pr/render.ts
[E31]: ../../skills/poteto-mode/scripts/watch-pr/cli.test.ts
[E32]: ../../skills/poteto-mode/scripts/watch-pr/github.test.ts
[E33]: ../../skills/poteto-mode/scripts/watch-pr/policy.test.ts
[E34]: ../../skills/statechart/scripts/test/pipeline.test.ts
[E35]: ../../skills/statechart/scripts/test/cli.test.ts
[E36]: ../../skills/statechart/scripts/test/lean-cli.test.ts
[E37]: ../../skills/statechart/scripts/test/lean-live.test.ts
[E38]: ../../automations/benny/skills/reproduce-and-fix-issues/references/control-adapter.md
[E39]: ../../SYNC-LOG.md
