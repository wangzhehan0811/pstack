<a id="feature-map-example"></a>
# 特征图示例

映射 Benny 可能重现的每个面向用户的功能。在驱动应用程序之前请阅读相关部分。将此地图保留在用户的角度。在运行时发现内部结构和当前代码路径，而不是将它们冻结在这里。

将此文件复制到`.cursor/automations/benny/`之外，例如复制到`.cursor/benny/feature-map.md`，并将`control.feature_map_path`设置为副本。包刷新不得覆盖它。

<a id="per-feature-template"></a>
## 每个功能模板

<a id="feature-name"></a>
### `<feature name>`

`<one-line user-visible purpose>`

<a id="how-a-user-gets-there"></a>
#### 用户如何到达那里

- 点击路径：`<screen> -> <menu, tab, or panel> -> <control>`
- 键盘快捷键：`<shortcut or none>`

<a id="how-the-control-adapter-drives-it"></a>
#### 控制适配器如何驱动它

- `<adapter action>` 与 `<inputs>` 应为 `<visible result>`。
- 复位：`<how the adapter returns to a fresh state>`。

<a id="stable-selectors"></a>
#### 稳定的选择器

- `<role and accessible name>`
- `<ARIA relationship>`
- `<data-component or purpose-named data attribute>`

切勿使用生成的 CSS 或 StyleX 类、动态哈希、子索引或脆弱的 DOM 位置。

<a id="states-to-exercise"></a>
#### 各国行使

- 默认、悬停、焦点可见、活动、禁用
- 加载，空，错误
- 选定、打开、展开
- `<relevant feature-specific variants>`

马克指出不适用。

<a id="preconditions-and-setup"></a>
#### 前提条件和设置

- 授权：`<account state>`
- 数据：`<fixture>`
- 权限：`<role>`
- 标志: `<flag or none>`
- 服务：`<required availability>`

<a id="evidence-and-cross-check"></a>
#### 证据和交叉检查

- 截图：`<app identity, feature, and discriminating state>`
- 视频：`<entry path, interaction, and final state>`
- 核对：`<read-only state or value that confirms the UI>`

<a id="gotchas"></a>
#### 陷阱

- `<known dead end or wrong surface>`
- `<safe environment translation>`

<a id="fictional-example"></a>
## 虚构的例子

这些功能属于虚构的任务应用程序。它们是示例，不是必需的 Benny 功能。

<a id="sign-in"></a>
### 登录

允许用户输入任务应用程序。

<a id="how-a-user-gets-there-1"></a>
#### 用户如何到达那里

- 打开应用程序并选择 `Sign in`。没有捷径。

<a id="how-the-control-adapter-drives-it-1"></a>
#### 控制适配器如何驱动它

- `open_app`、`click Sign in`、`fill credentials` 和 `click Continue` 应打开项目列表。
- 通过注销并清除一次性会话来重置。

<a id="stable-selectors-1"></a>
#### 稳定的选择器

- 按钮 `Sign in`、文本框 `Email` 和 `Password`、`data-component="sign-in-form"`

<a id="states-to-exercise-1"></a>
#### 各国行使

- 默认、焦点可见、提交、禁用、加载、错误

<a id="preconditions-and-setup-1"></a>
#### 前提条件和设置

- 一次性帐户和可用的身份验证服务

<a id="evidence-and-cross-check-1"></a>
#### 证据和交叉检查

- 通过项目列表记录登陆页面。检查只读会话状态。

<a id="gotchas-1"></a>
#### 陷阱

- 营销页面是错误的表面。缺少的身份验证服务是一个块。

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

- 选项卡和列表名为 `Items`，夹具名为行，`data-component="item-detail"`

<a id="states-to-exercise-2"></a>
#### 各国行使

- 加载、清空、错误、选定、打开、展开

<a id="preconditions-and-setup-2"></a>
#### 前提条件和设置

- 命名固定项目、读取权限、可用项目服务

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
- 通过恢复夹具来重置。

<a id="stable-selectors-3"></a>
#### 稳定的选择器

- 按钮 `Edit`、`New item`、`Save`、表单 `Item editor`、标签链接字段

<a id="states-to-exercise-3"></a>
#### 各国行使

- 默认、焦点可见、脏、验证、禁用、保存、错误、成功

<a id="preconditions-and-setup-3"></a>
#### 前提条件和设置

- 可编辑夹具、写入权限、可用保存服务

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

- 打开配置文件菜单，然后选择 `Settings`。

<a id="how-the-control-adapter-drives-it-4"></a>
#### 控制适配器如何驱动它

- `open_menu Profile`、`click Settings` 和 `toggle <preference>` 应更新控件。
- 通过恢复启动首选项来重置。

<a id="stable-selectors-4"></a>
#### 稳定的选择器

- 按钮 `Profile`，菜单项 `Settings`，区域 `Settings`，目的命名的首选项属性

<a id="states-to-exercise-4"></a>
#### 各国行使

- 关闭、打开、选定、焦点可见、禁用、加载、错误

<a id="preconditions-and-setup-4"></a>
#### 前提条件和设置

- 已登录测试帐户、已知偏好、可用偏好服务

<a id="evidence-and-cross-check-4"></a>
#### 证据和交叉检查

- 显示菜单路径和最终控制状态。以只读方式检查首选项值。

<a id="gotchas-4"></a>
#### 陷阱

- 操作系统设置是一个不同的表面。

<a id="completeness-checklist"></a>
## 完整性检查表

- 每个可复制的面向用户的功能都有一个部分。
- 每个部分都命名用户路径、适配器操作和重置。
- 选择器使用角色、名称、ARIA、稳定组件标记或目的命名属性。
- 没有选择器使用生成的类或 DOM 位置。
- 涵盖了相关的交互、加载、清空、错误、选中、展开状态。
- 身份验证、固定装置、权限、标志和服务都是明确的。
- 屏幕截图、视频和基础交叉检查要求是明确的。
- 列出了错误的表面、死胡同和安全环境转换。
- 实现细节仍然是运行时发现的。
