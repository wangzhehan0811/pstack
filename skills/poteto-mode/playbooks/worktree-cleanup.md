<a id="worktree-and-simulator-cleanup"></a>
### 工作树和模拟器清理

1. 快照和审核。记录 `df -h /`，然后运行 ​​`scripts/worktree-audit.sh [-b <pr-base-ref>] [repo-path]`（原理构建杠杆）。如果没有 `-b`，它会检查 `MERGED` 与 `origin/HEAD`，因此当 PR 瞄准另一个分支时传递 `-b origin/<branch>`。它从 `git worktree list` 读取路径，从不手动输入，因为手动输入的 `myrepo-worktrees/x` 会错过位于 `.cursor/worktrees/myrepo/x` 的路径（结构中的原理编码课程）。它按大小、年龄、合并状态、未提交的工作、PR 状态以及触及它的最新聊天对每个工作树进行分类，然后建议一个存储桶。成绩单扫描速度很慢，因此请背景扫描。
2. 该桶是建议，而不是许可。固定的和活跃的聊天才是真正的产物（原理证明它有效）。从用户或侧边栏获取该集合并交叉检查每个候选项。该控制杆已将 `safe` 标记为用户已固定的工作树，因此固定的集合获胜。
3. 删除前验证使用情况。对于每个 `verify-recent-chat` 行或任何您怀疑的内容，扇出子代理来读取记录并报告聊天是固定的还是正在进行的以及它涉及哪些工作树（原则-保护-上下文-窗口，记录是批量的）。固定的聊天通过后台子代理将竞技场和复现树生成到同级工作树中，即使它们的名字从未出现在侧边栏上，它们也会被使用。根据子代理部分，选择作业的每个子代理的推理级别。
4. 因不可挽回的损失而暂停。 `wip:N` 是 N 个跟踪的未提交编辑。首先显示差异并做出决定，因为删除干净的工作树可以从其分支中恢复，但未提交的工作已经消失。 `scratch:N` 是未跟踪的一次性文件，可以安全丢弃，但请命名文件。根据 Autonomy 的规定，清理、合并和未使用的收益。 `wip` 和使用中暂停。
5. 修剪确认的集合。每个路径，`git worktree remove --force <path>`。如果该目录在忽略的构建产物上仍然存在，则为 `rm -rf`，然后为 `git worktree prune`。分支引用仍然存在，因此不会丢失任何提交。与`df -h /`确认并重新列出。
6. 模拟器和其他回收机。模拟器通常是第二大胜利。 `xcrun simctl --set testing delete all`（XCTestDevices 克隆）、`xcrun simctl delete unavailable` 和 `xcrun simctl runtime list`，然后是旧运行时的 `runtime delete <id>`。需要时提供更多：Xcode `DerivedData` 和 `iOS DeviceSupport`、`~/Library/Application Support/Cursor`（`state.vscdb.backup` 和 `snapshots/roots/<root>`，其中 `<root>` 以您作为工作区气球打开的文件夹命名）、包缓存（pnpm、uv、brew、yarn）。仅清除用户未表示要保留的缓存。

这是一本在没有代码审查的情况下删除用户状态的操作手册，所以上面的门是审查。

**回复：** `df -h /` 之前和之后，空间回收，工作树修剪，以及每个保留的一行原因（正在使用哪个聊天，或未提交的工作）。
