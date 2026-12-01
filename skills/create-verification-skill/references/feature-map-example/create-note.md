<a id="create-a-note"></a>
# 创建笔记

创建笔记允许用户从浏览器或 CLI 保存带标题的笔记、取消未完成的草稿，并从第二个面向用户的视图确认保存的笔记。

<a id="sub-features"></a>
## Sub-features

- `create-open` 从每个浏览器入口点打开一个空白编辑器。
- `create-save` 保留标题和正文。
- `create-cancel` 丢弃未完成的浏览器草稿。
- `create-cli` 从终端创建相同结构的笔记。

<a id="how-to-get-to-it-user-pov"></a>
## How to get to it (user POV)

- 选择浏览器工具栏中的 `New note` 按钮。
- 当焦点位于可编辑字段之外时，在浏览器中按 `n`。
- 在终端中运行 `notes create --title <title> --body <body>`。

<a id="driving-it-with-control-notes"></a>
## Driving it with control-notes

Preconditions:

- Notes 在以下地址运行正常： `http://127.0.0.1:4173`.
- 不存在标题为 `Release checklist` 的笔记。
- `control-notes doctor` 报告预期的 URL 和一次性数据目录。

- **打开编辑器。** 选择 `New note`。运行 `control-notes browser click --role button --name "New note"`。名为 `Note editor` 的表单出现，焦点位于 `Title` 文本框中。
- **输入内容。** 输入标题和正文。运行 `control-notes browser fill --role textbox --name "Title" --value "Release checklist"` 和 `control-notes browser fill --role textbox --name "Body" --value "Tag and publish"`。 `Save note` 按钮变为启用状态。
- **保存笔记。** 选择 `Save note`。运行 `control-notes browser click --role button --name "Save note"`。将出现名为 `Note saved` 的状态，标题为 `Release checklist`。
- **确认持久性。** 返回笔记列表并重新打开笔记。运行 `control-notes browser click --role link --name "All notes"` 和 `control-notes browser click --role link --name "Release checklist"`。编辑器显示两个保存的值。
- **取消草稿。** 打开新笔记，输入 `Discard me`，然后选择 `Cancel`。运行 `control-notes browser click --role button --name "New note"`、`control-notes browser fill --role textbox --name "Title" --value "Discard me"` 和 `control-notes browser click --role button --name "Cancel"`。笔记列表返回，并且没有 `Discard me` 链接。
- **CLI 条目。** 创建第二个笔记。运行 `control-notes cli -- notes create --title "CLI note" --body "Created from terminal" --format json`。退出码为 `0`，标准输出包含新笔记 ID 和标题。
- **证明。** 从 `All notes` 中重新打开两篇已保存笔记。运行 `control-notes browser snapshot --aria --path artifacts/create-note/list.aria.txt` 和 `control-notes browser screenshot --path artifacts/create-note/list.png`。产物显示 `Release checklist` 和 `CLI note`。

<a id="gotchas"></a>
## Gotchas

- 当文本框具有焦点时按 `n` 键入字符而不是打开新编辑器。
- 保存时标题首尾空白会被去除。断言渲染的标题，而不是草稿输入值。
- 仅保存状态不足以证明。从列表中重新打开笔记。
- 在夹具清理期间移除 `Release checklist` 和 `CLI note`，但保留其证据产物。
