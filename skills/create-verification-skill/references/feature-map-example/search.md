<a id="search-notes"></a>
# 搜索笔记

搜索允许用户按标题或正文文本查找笔记、检查匹配的笔记，并区分不匹配的内容和不可用的搜索。

<a id="sub-features"></a>
## Sub-features

- `search-open` 从每个支持的浏览器入口点打开搜索。
- `search-match` 返回标题和正文匹配，而不更改笔记数据。
- `search-open-result` 在笔记编辑器中打开结果。
- `search-empty` 显示没有匹配项的查询的完全空状态。
- `search-clear` 删除查询并恢复最近笔记视图。
- `search-cli` 从终端返回相同的匹配笔记。

<a id="how-to-get-to-it-user-pov"></a>
## How to get to it (user POV)

- 选择浏览器工具栏中的 `Search` 按钮。
- 当焦点位于可编辑字段之外时，在浏览器中按 `/`。
- 在终端中运行 `notes search <query>`。

<a id="driving-it-with-control-notes"></a>
## Driving it with control-notes

Preconditions:

- Notes 在以下地址运行正常： `http://127.0.0.1:4173`.
- 一次性数据目录包含 `Quarterly plan` 和正文文本 `Draft budget`。
- `control-notes doctor` 报告预期的 URL 和数据目录。

- **工具栏条目。** 选择 `Search` 按钮。运行 `control-notes browser click --role button --name "Search"`。将出现一个名为 `Search notes` 的对话框，焦点位于其搜索框中。
- **键盘输入。** 关闭对话框，聚焦页面，然后按 `/`。运行 `control-notes browser press --key "/"`。出现相同的对话框，并且页面不插入斜杠。
- **标题匹配。** 输入 `quarterly`。运行 `control-notes browser fill --role searchbox --name "Search notes" --value "quarterly"`。 `Search results` 列表包含 `Quarterly plan`，但不包含 `Grocery list`。
- **正文匹配。** 将查询替换为 `budget`。运行 `control-notes browser fill --role searchbox --name "Search notes" --value "budget"`。结果 `Quarterly plan` 仍然可见，并带有正文匹配摘要。
- **打开结果。** 选择 `Quarterly plan`。运行 `control-notes browser click --role link --name "Quarterly plan"`。对话框关闭，编辑器标题显示为 `Quarterly plan`。
- **空状态。** 重新打开搜索并输入 `volcano`。运行 `control-notes browser fill --role searchbox --name "Search notes" --value "volcano"`。搜索完成后，会出现名为 `No matching notes` 的状态。
- **清除查询。**选择`Clear search`。运行 `control-notes browser click --role button --name "Clear search"`。搜索框为空，`Recent notes` 区域替换结果列表。
- **CLI 匹配。** 从终端搜索。运行 `control-notes cli -- notes search "quarterly" --format json`。退出码为 `0`，stdout 包含一个标题为 `Quarterly plan` 的对象。
- **CLI 无匹配。** 搜索缺失值。运行 `control-notes cli -- notes search "volcano" --format json`。退出码为 `0`，标准输出为 `[]`。
- **证明。** 捕获填充的结果状态。运行 `control-notes browser snapshot --aria --path artifacts/search/results.aria.txt` 和 `control-notes browser screenshot --path artifacts/search/results.png`。这两个产物都标识 Notes、查询和 `Quarterly plan`。

<a id="gotchas"></a>
## Gotchas

- 当编辑器或搜索框具有焦点时按 `/` 会插入文本而不是打开搜索。
- 结果在短暂的防抖等待后更新。等待结果列表或者为空状态，而不是固定时长休眠。
- 除非用户启用 `Include archived`，否则存档的笔记将被排除。
- CLI 默认为人类可读的输出。使用 `--format json` 进行稳定断言。
- 打开结果会更改浏览器状态。在证明另一个查询之前重新打开搜索。
