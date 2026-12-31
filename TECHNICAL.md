# Technical Overview

本文档提供已脱敏的高层技术说明。具体网络地址、证书指纹、内部域名映射和原始逆向记录不包含在公开仓库中。

## 架构

工具复用学校授权网络环境中已有的学术资源访问能力：

```text
Firefox 独立 Profile
  |
  | 学校环境提供的 DoH 解析
  v
按网络策略分流
  |
  | 普通站点：保持直连
  | 授权资源：进入学术资源网关
  v
目标资源
```

浏览器不依赖本地 SOCKS 或 HTTP 代理端口，也不启动额外的代理进程。

## Firefox 配置

每次启动时，工具会写入独立的 Firefox `user.js`：

```text
network.trr.mode = 2
network.trr.uri = <学校提供的 DoH 模板>
network.trr.custom_uri = <学校提供的 DoH 模板>
network.proxy.type = 0
security.enterprise_roots.enabled = true
```

`network.trr.mode = 2` 表示 DoH 优先，并在 DoH 拒绝或不可用时允许 Firefox 回退原生 DNS。这样可以同时兼容需要通过 DoH 分流的资源和学校主页、国内域名。实际模板由工具运行环境提供，公开文档不列出具体地址。

## 证书生命周期

部分按策略路由的资源会由学术资源网关提供 HTTPS 证书。Firefox 与启用 HTTPS 扫描的安全软件都需要验证该证书链。

启动器的处理顺序：

1. 检查当前用户是否已经永久信任目标根证书。
2. 如果未信任，仅在 Firefox 会话期间加入当前用户根证书存储。
3. 为每个专用 Firefox 会话登记本地信任租约，用于并发会话协调和异常退出恢复。
4. 只有最后一个活跃 Scholar Firefox 会话退出后，才删除由工具添加的临时信任。

如果用户已经自行永久信任同一张根证书，启动器不会删除该信任。

## 为什么使用独立 Firefox Profile

独立 Profile 可以避免修改用户的默认搜索、扩展、Cookie、历史和证书设置，同时让 DoH、代理模式和临时信任只作用于专用会话。

工具每次启动都会重新生成 `user.js`，但不会删除 Profile 内的正常浏览器数据。

## 为什么不使用 Firefox 扩展

普通 WebExtension 无法：

- 修改 `network.trr.*` 等原生解析配置
- 替换任意域名的底层 DNS 应答
- 导入或移除浏览器和系统的根证书信任
- 调整安全软件的 TLS 校验链
- 在透明层重定向任意 HTTPS 连接

因此，核心能力必须由 Firefox Profile 配置和本地启动器完成。

## 兼容性

要求：

- Windows 10 或 Windows 11
- Mozilla Firefox
- Windows PowerShell 5.1 或更高版本

已知注意事项：

- HTTPS 扫描软件可能参与证书链校验，因此需要接受本轮会话的临时根证书信任。
- DoH 可用性和分流策略取决于学校网络环境，离开授权网络后不保证可用。
- 工具只面向授权的国际学术资源访问场景。

## 公开文档边界

仓库中的公开文档不包含：

- 具体校园网出口或网关 IP
- 具体 DoH 后端地址
- 根证书或叶证书指纹
- 内部域名到网关的映射表
- 原始二进制逆向字符串和调试记录

这些信息仅保存在本地未跟踪记录中，或在发布前经过脱敏。
