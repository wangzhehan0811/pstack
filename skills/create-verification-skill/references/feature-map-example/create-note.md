<a id="create-a-note"></a>
# 创建注释

创建注释允许用户从浏览器或 CLI 保存带标题的注释、取消未完成的草稿，并从第二个面向用户的视图确认保存的注释。

<a id="sub-features"></a>
## 子功能

- `create-open` 从每个浏览器入口点打开一个空白编辑器。
- `create-save` 保留标题和正文。
- `create-cancel` 丢弃未完成的浏览器草稿。
- `create-cli` 从终端创建相同的音符形状。

<a id="how-to-get-to-it-user-pov"></a>
## 如何到达（用户POV）

- 选择浏览器工具栏中的 `New note` 按钮。
- 当焦点位于可编辑字段之外时，在浏览器中按 `n`。
- 在终端中运行 `notes create --title <title> --body <body>`。

<a id="driving-it-with-control-notes"></a>
## 用控制音符驱动它

前提条件：

- Notes is healthy at `http://127.0.0.1:4173`.
- No note is titled `Release checklist`.
- `control-notes doctor` 报告预期的 URL 和一次性数据目录。

- **打开编辑器。** 选择 `New note`。运行 `control-notes browser click --role button --name "New note"`。名为 `Note editor` 的表单出现，焦点位于 `Title` 文本框中。
- **输入内容。** 输入标题和正文。运行 `control-notes browser fill --role textbox --name "Title" --value "Release checklist"` 和 `control-notes browser fill --role textbox --name "Body" --value "Tag and publish"`。 `Save note` 按钮变为启用状态。
- **Save note.** Choose `Save note`.运行 `control-notes browser click --role button --name "Save note"`。将出现名为 `Note saved` 的状态，标题为 `Release checklist`。
- **确认持久性。** 返回笔记列表并重新打开笔记。运行 `control-notes browser click --role link --name "All notes"` 和 `control-notes browser click --role link --name "Release checklist"`。编辑器显示两个保存的值。
- **取消草稿。** 打开新笔记，输入 `Discard me`，然后选择 `Cancel`。运行 `control-notes browser click --role button --name "New note"`、`control-notes browser fill --role textbox --name "Title" --value "Discard me"` 和 `control-notes browser click --role button --name "Cancel"`。注释列表返回，并且没有 `Discard me` 链接。
- **CLI 条目。** 创建第二个注释。运行 `control-notes cli -- notes create --title "CLI note" --body "Created from terminal" --format json`。退出代码 `0` 和标准输出包含新注释 ID 和标题。
- **证明。** 重新打开 `All notes` 中保存的笔记。运行 `control-notes browser snapshot --aria --path artifacts/create-note/list.aria.txt` 和 `control-notes browser screenshot --path artifacts/create-note/list.png`。产物显示 `Release checklist` 和 `CLI note`。

<a id="gotchas"></a>
## 陷阱

- 当文本框具有焦点时按 `n` 键入字符而不是打开新编辑器。
- 保存时标题会被修剪。断言渲染的标题，而不是草稿输入值。
- 仅保存状态不足以证明。从列表中重新打开注释。
- 在夹具清理期间移除 `Release checklist` 和 `CLI note`，但保留其校样产物。
