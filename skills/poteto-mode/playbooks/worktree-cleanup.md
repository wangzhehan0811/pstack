<a id="worktree-and-simulator-cleanup"></a>
### 工作树和模拟器清理

1. 建立快照并审计。记录 `df -h /`，再运行 `scripts/worktree-audit.sh [-b <pr-base-ref>] [repo-path]`（principle-build-the-lever）。未传 `-b` 时，它相对 `origin/HEAD` 检查 `MERGED`；PR 目标为其他分支时，传入 `-b origin/<branch>`。路径从 `git worktree list` 读取，绝不手填，因为手填 `myrepo-worktrees/x` 会漏掉实际位于 `.cursor/worktrees/myrepo/x` 的工作树（principle-encode-lessons-in-structure）。工具按大小、存续时间、合并状态、未提交工作、PR 状态和最近使用它的聊天分类，再建议所属类别。会话记录扫描较慢，应后台运行。
2. 分类只是建议，不是许可。置顶与活跃聊天才是真实依据（principle-prove-it-works）。从用户或侧边栏取得该集合，逐个交叉核对候选项。工具曾将用户已置顶的工作树标为 `safe`，因此以置顶集合为准。
3. 删除前核实使用情况。对每个 `verify-recent-chat` 条目或任何存疑项，并行派子代理读取会话记录，报告聊天是否置顶或仍在进行，以及使用哪些工作树（principle-guard-the-context-window，会话记录属于大批量内容）。置顶聊天可能通过后台子代理，在同级工作树中创建竞赛方案和复现环境；即使名称未出现在侧边栏，这些工作树仍在使用中。按照“子代理”部分，为其选择适合任务的推理级别。
4. 遇到不可恢复的损失时暂停。`wip:N` 表示 N 项已跟踪但未提交的修改。先展示差异并取得决定，因为干净工作树可从分支恢复，未提交工作却会丢失。`scratch:N` 表示未跟踪的一次性文件，可以丢弃，但要列明文件。按照“自主执行”规则，干净、已合并且未使用的工作树可继续清理；存在 `wip` 或正在使用时暂停。
5. 清理已确认集合。逐路径执行 `git worktree remove --force <path>`。若目录因被忽略的构建产物仍然存在，则用 `rm -rf` 删除，再执行 `git worktree prune`。分支引用保留，不会丢失提交。用 `df -h /` 确认并重新列出工作树。
6. 模拟器及其他空间回收。模拟器通常是下一个主要回收来源。使用 `xcrun simctl --set testing delete all`（XCTestDevices 克隆）、`xcrun simctl delete unavailable` 和 `xcrun simctl runtime list`，再用 `runtime delete <id>` 删除旧运行时。必要时还可清理 Xcode `DerivedData` 和 `iOS DeviceSupport`、`~/Library/Application Support/Cursor`（`state.vscdb.backup` 和 `snapshots/roots/<root>`，其中以曾作为工作区打开的文件夹命名的 `<root>` 可能膨胀），以及包缓存（pnpm、uv、brew、yarn）。只清理用户未要求保留的缓存。

这是唯一会删除用户状态、却没有代码评审来发现失误的操作手册，因此上述门禁就是评审。

**回复：** 清理前后的 `df -h /` 和回收空间、已移除的工作树，以及每个保留项的一行理由（被哪个聊天使用，或存在未提交工作）。
