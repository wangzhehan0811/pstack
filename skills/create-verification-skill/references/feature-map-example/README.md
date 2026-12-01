<a id="notes-verification-map"></a>
# Notes 功能验证清单

该目录是用于验证 Notes 面向用户的行为的维护源。在驱动应用程序之前阅读索引，然后使用匹配的功能文件作为操作步骤。

<a id="baseline-preconditions"></a>
## 基线前提条件

- 使用一次性数据目录在 `http://127.0.0.1:4173` 启动 Notes。
- 设置 `NOTES_DATA_DIR=/tmp/notes-verify-$RUN_ID` 以便并发运行不共享状态。
- 种子笔记标题为 `Quarterly plan` 和 `Grocery list`。
- 将 `control-notes` 和 `notes` CLI 放在 `PATH` 上。
- 运行 `control-notes doctor` 并确认其报告预期的 URL、数据目录和构建版本。
- 切勿驱动未由此验证运行启动的实例。

<a id="driving-conventions"></a>
## 操作约定

- 从基线状态开始每个操作步骤，除非其先决条件另有说明。
- 优先选择 ARIA 角色和可访问名称，而不是 CSS 选择器或 DOM 位置。
- 将每个命令视为字面意思。保持引用的名称和标志不变。
- 通过 `control-notes browser` 运行浏览器操作。
- 通过 `control-notes cli -- <command>` 运行终端操作。
- 数据变更后恢复种子数据。清理过程中请勿移除证据产物。

<a id="proof-and-skip-reporting"></a>
## 证据与跳过项报告

- 捕获用户操作和结果状态，而不仅仅是最终屏幕。
- UI 证明包括 ARIA 快照和应用程序身份可见的屏幕截图。
- CLI 证明包括命令、stdout、stderr 和退出代码。
- 数据变更证明包括存储值的只读第二视图。
- 记录每个产物使用的功能 ID 和入口点。
- 报告尝试命令和未满足先决条件的不可达路径。
- 不能因另一条路径验证通过，就将跳过的入口也报为已验证。

<a id="feature-entry-contract"></a>
## 功能条目约定

每个功能文件都以 H1 标题和一个描述用户可见行为的段落开头。然后，它按此顺序恰好使用四个 H2 部分。

1. `Sub-features` 列出了每个行为一行的短 ID。
2. `How to get to it (user POV)` 列出每个用户入口点。
3. `Driving it with <harness>` 以 `Preconditions:` 开头，并使用带标签的项目符号，将每个用户操作与精确的命令和可观察的结果配对。
4. `Gotchas` 列出了可能浪费验证运行或使验证运行无效的陷阱。

将实施细节保留在功能清单之外。仅命名用户路径、稳定句柄、所需状态、命令和可观察的证据。

<a id="features"></a>
## 功能

- [创建笔记](./create-note.md) 涵盖浏览器和CLI的创建、取消、持久化和清理。
- [搜索笔记](./search.md) 涵盖工具栏、键盘和 CLI 匹配、空和清除状态的搜索。
