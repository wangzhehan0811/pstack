<a id="feature-map-example"></a>
# 功能映射示例

映射 Benny 可能复现的每个面向用户的功能。在驱动应用程序之前请阅读相关部分。从用户视角描述此映射。在运行时发现内部结构和当前代码路径，而不是将它们冻结在这里。

将此文件复制到`.cursor/automations/benny/`之外，例如复制到`.cursor/benny/feature-map.md`，并将`control.feature_map_path`设置为副本。包刷新不得覆盖它。

<a id="per-feature-template"></a>
## 每个功能模板

<a id="feature-name"></a>
### `<功能名称>`

`<用一句话描述用户可见的用途>`

<a id="how-a-user-gets-there"></a>
#### 用户如何到达那里

- 点击路径：`<界面> -> <菜单、选项卡或面板> -> <控件>`
- 键盘快捷键：`<快捷键，或填无>`

<a id="how-the-control-adapter-drives-it"></a>
#### 控制适配器如何驱动它

- 执行 `<适配器操作>` 并传入 `<输入>` 后，应得到 `<可见结果>`。
- 复位：`<适配器如何恢复初始状态>`。

<a id="stable-selectors"></a>
#### 稳定的选择器

- `<角色与无障碍名称>`
- `<ARIA 关系>`
- `<data-component 属性，或按用途命名的 data 属性>`

切勿使用生成的 CSS 或 StyleX 类、动态哈希、子索引或脆弱的 DOM 位置。

<a id="states-to-exercise"></a>
#### 需要覆盖的状态

- 默认、悬停、焦点可见、活动、禁用
- 加载，空，错误
- 选定、打开、展开
- `<该功能特有的相关状态变体>`

标明哪些状态不适用。

<a id="preconditions-and-setup"></a>
#### 前提条件和设置

- 身份验证：`<账户状态>`
- 数据：`<测试数据>`
- 权限：`<角色>`
- 标志: `<参数开关，或填无>`
- 服务：`<所需服务及其可用性>`

<a id="evidence-and-cross-check"></a>
#### 证据和交叉检查

- 截图：`<应用标识、功能及用于区分结果的状态>`
- 视频：`<入口路径、交互过程和最终状态>`
- 核对：`<用于核对界面的只读状态或数值>`

<a id="gotchas"></a>
#### 陷阱

- `<已知无法走通的路径或错误操作界面>`
- `<安全的环境适配方式>`

<a id="fictional-example"></a>
## 虚构的例子

这些功能属于虚构的任务应用程序。它们是示例，不是必需的 Benny 功能。

<a id="sign-in"></a>
### 登录

让用户进入任务应用程序。

<a id="how-a-user-gets-there-1"></a>
#### 用户如何到达那里

- 打开应用程序并选择 `Sign in`。没有快捷键。

<a id="how-the-control-adapter-drives-it-1"></a>
#### 控制适配器如何驱动它

- `open_app`、`click Sign in`、`fill credentials` 和 `click Continue` 应打开项目列表。
- 通过注销并清除一次性会话来重置。

<a id="stable-selectors-1"></a>
#### 稳定的选择器

- 按钮 `Sign in`、文本框 `Email` 和 `Password`、`data-component="sign-in-form"`

<a id="states-to-exercise-1"></a>
#### 需要覆盖的状态

- 默认、焦点可见、提交、禁用、加载、错误

<a id="preconditions-and-setup-1"></a>
#### 前提条件和设置

- 一次性帐户和可用的身份验证服务

<a id="evidence-and-cross-check-1"></a>
#### 证据和交叉检查

- 录制从落地页到项目列表的全过程。检查只读会话状态。

<a id="gotchas-1"></a>
#### 陷阱

- 营销页面不是正确的操作界面。身份验证服务不可用会阻塞测试。

<a id="item-list-and-detail"></a>
### 项目清单和详细信息

允许用户浏览项目并打开一个。

<a id="how-a-user-gets-there-2"></a>
#### 用户如何到达那里

- 打开 `Items` 选项卡，然后选择一行。

<a id="how-the-control-adapter-drives-it-2"></a>
#### 控制适配器如何驱动它

- `select_tab Items` 和 `click <fixture item>` 应打开其详细信息。
- 通过关闭详细信息并清除选择来重置。

<a id="stable-selectors-2"></a>
#### 稳定的选择器

- 选项卡和列表名为 `Items`，以测试数据名称标识的行，`data-component="item-detail"`

<a id="states-to-exercise-2"></a>
#### 需要覆盖的状态

- 加载、空数据、错误、选定、打开、展开

<a id="preconditions-and-setup-2"></a>
#### 前提条件和设置

- 有明确名称的测试项目、读取权限、可用项目服务

<a id="evidence-and-cross-check-2"></a>
#### 证据和交叉检查

- 显示选择和匹配的详细标题。检查所选项目 ID。

<a id="gotchas-2"></a>
#### 陷阱

- 搜索结果可能看起来相似，但使用不同的路径。

<a id="item-editor"></a>
### 项目编辑器

允许用户创建或编辑项目。

<a id="how-a-user-gets-there-3"></a>
#### 用户如何到达那里

- 从详细信息中选择 `Edit` 或从列表中选择 `New item`。

<a id="how-the-control-adapter-drives-it-3"></a>
#### 控制适配器如何驱动它

- `click Edit`、`fill <field>` 和 `click Save` 应更新详细信息。
- 通过恢复测试数据来重置。

<a id="stable-selectors-3"></a>
#### 稳定的选择器

- 按钮 `Edit`、`New item`、`Save`、表单 `Item editor`、与标签关联的字段

<a id="states-to-exercise-3"></a>
#### 需要覆盖的状态

- 默认、焦点可见、有未保存修改、校验中、禁用、保存中、错误、成功

<a id="preconditions-and-setup-3"></a>
#### 前提条件和设置

- 可编辑测试数据、写入权限、可用保存服务

<a id="evidence-and-cross-check-3"></a>
#### 证据和交叉检查

- 通过更新的详细信息显示字段更改。以只读方式检查存储的项目值。

<a id="gotchas-3"></a>
#### 陷阱

- 不要注入表单状态。只读详细信息字段不是编辑器。

<a id="settings"></a>
### 设置

允许用户更改个人偏好。

<a id="how-a-user-gets-there-4"></a>
#### 用户如何到达那里

- 打开个人资料菜单，然后选择 `Settings`。

<a id="how-the-control-adapter-drives-it-4"></a>
#### 控制适配器如何驱动它

- `open_menu Profile`、`click Settings` 和 `toggle <preference>` 应更新控件。
- 通过恢复初始偏好值来重置。

<a id="stable-selectors-4"></a>
#### 稳定的选择器

- 按钮 `Profile`，菜单项 `Settings`，区域 `Settings`，按用途命名的首选项属性

<a id="states-to-exercise-4"></a>
#### 需要覆盖的状态

- 关闭、打开、选定、焦点可见、禁用、加载、错误

<a id="preconditions-and-setup-4"></a>
#### 前提条件和设置

- 已登录测试帐户、已知偏好、可用偏好服务

<a id="evidence-and-cross-check-4"></a>
#### 证据和交叉检查

- 显示菜单路径和最终控制状态。以只读方式检查首选项值。

<a id="gotchas-4"></a>
#### 陷阱

- 操作系统设置属于另一个操作界面。

<a id="completeness-checklist"></a>
## 完整性检查表

- 每个可复现的面向用户的功能都有一个部分。
- 每个部分都命名用户路径、适配器操作和重置。
- 选择器使用角色、名称、ARIA、稳定组件标记或按用途命名的属性。
- 没有选择器使用生成的类或 DOM 位置。
- 涵盖了相关的交互、加载、空数据、错误、选中、展开状态。
- 身份验证、测试数据、权限、标志和服务都是明确的。
- 屏幕截图、视频和底层状态交叉检查要求是明确的。
- 列出了错误的操作界面、无法走通的路径及安全的环境适配方式。
- 实现细节仍然是运行时发现的。
