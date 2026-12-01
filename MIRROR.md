<a id="syncing-this-mirror"></a>
# 正在同步此镜像

此存储库镜像 [`cursor/plugins/pstack`](https://github.com/cursor/plugins/tree/main/pstack) 并保留自身修改：`README.md` 顶部的镜像说明，以及部分技能中不依赖特定运行环境的改写。

本地定制还包括全部 Markdown 的中文版本和代码中文注释。合并上游变更时，需要保留这些本地化内容，并同步更新译文。

两个分支可以保证这些编辑的安全：

- `upstream` 准确保存 Cursor 的文件，没有本地编辑。
- `main` 是 `upstream` 加上该镜像的编辑。

切勿将 Cursor 的文件直接复制到 `main` 上。这会删除编辑。

<a id="steps"></a>
## 步骤

1. 将 Cursor 的最新 `pstack/` 文件夹复制到 `upstream` 分支：

   ```bash
   git clone --depth 1 --filter=blob:none --sparse https://github.com/cursor/plugins.git /tmp/cursor-plugins
   git -C /tmp/cursor-plugins sparse-checkout set pstack
   git switch upstream
   rsync -a --delete --exclude .git --exclude MIRROR.md /tmp/cursor-plugins/pstack/ ./
   git add -A
   git commit -m "upstream: cursor/plugins/pstack @ $(git -C /tmp/cursor-plugins rev-parse --short HEAD)"
   ```

2. 将其合并到`main`中。 Git 仅应用上游更改的内容并保留镜像的编辑：

   ```bash
   git switch main
   git merge upstream
   ```

   冲突意味着Cursor改变了一行，这个镜像也改变了。保留Cursor的新含义并重新应用运行环境中性措辞。

   还要保留 `README.md` 中“此镜像的更改内容”下列出的社区修复程序，除非 Cursor 已发布相同的修复程序。然后采用 Cursor 的版本并从该列表中删除修复程序。

   镜像仅承载缺陷修复。改变技能告诉代理的内容的 PR（例如新的样式规则）属于 cursor/plugins 的上游。此类 PR 不在镜像仓库接受。

3. 刷新随仓库附带的 Comment Sicko 提示，并检查是否新增了仅适用于 Cursor 的指令：

   ```bash
   cp agents/comment-sicko.md skills/no-comments/references/comment-sicko.md
   git diff upstream@{1} upstream -- skills | grep -nE '\.cursor/|agent-transcripts|cursor-team-kit|create-skill|Task'
   ```

   以与现有编辑相同的方式重写所有新的匹配项。 `skills/poteto-mode/SKILL.md` 中的运行环境部分列出了映射。

   然后为 Codex 添加“仅允许显式调用”的标记。 Codex 会忽略 `disable-model-invocation: true` 并读取 `agents/openai.yaml`，因此此脚本会为每个标记的技能写入该文件，并删除为后来移除该标记的技能生成的文件：

   ```bash
   python3 mirror-assets/codex-policy.py
   ```

4. 在 `SYNC-LOG.md` 的顶部添加一行，其中包含日期、上游版本和结果。当上游没有任何变化时也添加一个。

5. 推送两个分支：

   ```bash
   git push origin main upstream
   ```
