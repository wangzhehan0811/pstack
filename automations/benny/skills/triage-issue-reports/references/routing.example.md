<a id="routing-map-example"></a>
# 路由图示例

将此文件复制到 `.cursor/automations/benny/` 外部，例如复制到 `.cursor/benny/routing.md`，并替换每个占位符。将 `routing.map_path` 指向副本。包刷新不得覆盖它。

问题分流技能将其视为数据。路由匹配需要来自报告或原因追踪的证据。仅关键字匹配是不够的。

```yaml
routes:
  - name: "billing-example"
    match:
      product_areas:
        - "billing-area-placeholder"
      code_paths:
        - "billing-code-path-placeholder"
      error_signatures:
        - "billing-error-placeholder"
    destination:
      slack_channel: "billing-channel-placeholder"
      tracker_team: "billing-team-placeholder"
    owners:
      - "billing-owner-placeholder"
    allow_feature_owner_ping: false

  - name: "desktop-example"
    match:
      product_areas:
        - "desktop-area-placeholder"
      code_paths:
        - "desktop-code-path-placeholder"
      error_signatures:
        - "desktop-error-placeholder"
    destination:
      slack_channel: "desktop-channel-placeholder"
      tracker_team: "desktop-team-placeholder"
    owners:
      - "desktop-owner-placeholder"
    allow_feature_owner_ping: false

fallback:
  destination: ""
  owners: []
  allow_feature_owner_ping: false

ping_policy:
  default: "off"
  allow:
    - "configured-feature-owner"
    - "confirmed-regression-author"
  deny:
    - "broad-on-call-group"
    - "unverified-owner"
```

<a id="rules"></a>
## 规则

- 将 `fallback.destination` 留空，除非一支团队接受所有不匹配的报告。
- 使用稳定的产品区域、代码路径和错误签名。
- 不要在公共副本中包含私人数据。
- 请勿将原始用户或频道 ID 粘贴到将发布的示例中。
- 在目标团队同意之前，保持功能负责人 ping 关闭。
- 重新分流只是告诉报告者该去哪里。自动化永远不会交叉发布。
