# Scholar Firefox Tool

面向贵州大学国际学术资源访问场景的 Firefox 下位替代工具。

> 非官方项目。本项目与贵州大学、Mozilla、AI 浏览器（千问-科创版）、Open 浏览器及夸克浏览器（云桥版）不存在隶属、授权、合作或背书关系。

## 背景

学校自 2026 年 6 月起开通国际学术资源访问服务，并于 2026 年 12 月发布进一步推广使用的通知。官方访问方式是在接入校园网后，通过学校平台获取配套专用浏览器并使用相关资源。

学校官方入口为 <https://scholar.edu.cn/>，配套专用浏览器及命令行工具下载页为 <https://scholar.edu.cn/client-application-download>。本项目遵循这一使用场景，将标准 Firefox 作为下位替代浏览器层；学校认证、资源范围、官方安装包和网络策略仍由官方服务决定。

## 项目定位

Scholar Firefox Tool 将标准 Firefox 配置为一个隔离的学术资源访问入口，作为以下校内专用浏览器的下位替代：

- AI 浏览器（千问-科创版）
- Open 浏览器
- 夸克浏览器（云桥版）

“下位替代”表示在相同的授权使用场景中，以更低的系统侵入性、更小的组件范围和更透明的生命周期，提供 Firefox 启动与网络配置能力。本项目不复制上述产品，也不绕过学校认证、计费或访问控制。

## 下载与启动

1. 从 [Releases](https://github.com/lxbsdsg/ScholarFirefoxTool/releases/latest) 下载并解压最新发行包。
2. 确认已安装 Mozilla Firefox。
3. 双击 `Start-ScholarFirefox.vbs` 启动专用会话。

本项目不分发或托管学校官方专用浏览器。需要官方安装包时，请访问 <https://scholar.edu.cn/client-application-download>。

需要控制台输出时使用：

```text
Start-ScholarFirefox.cmd
```

首次启动后，运行配置保存在：

```text
%LOCALAPPDATA%\ScholarFirefoxTool
```

也可以直接传入网址：

```powershell
.\Start-ScholarFirefox.cmd "https://scholar.edu.cn/"
```

## 工具行为

启动器只做四件事：

1. 创建并维护一个独立的 Firefox 配置。
2. 设置学校网络环境提供的 DoH 解析与直连代理模式。
3. 仅在 Firefox 会话期间临时启用必要的根证书信任。
4. Firefox 退出后删除临时信任，并清理异常退出遗留状态。

工具不会修改默认 Firefox 配置，不会安装 Firefox 扩展，也不会在正常退出后留下 Scholar 根证书信任。

## 适用条件

- Windows 10 或 Windows 11
- 已安装 Mozilla Firefox
- 位于学校授权并允许使用相关网络能力的连接环境
- 遵守学校网络、账号和信息资源使用规范，仅用于教学科研

## 安全与隐私

- 经策略命中的 HTTPS 流量会经过所在网络的学术资源网关，网关可以观察或重签相应会话。
- 根证书仅在专用 Firefox 会话期间临时信任。不要在专用窗口中登录网银或其他高敏感账户。
- 卡巴斯基等 HTTPS 扫描软件可能要求额外的证书互信。启动器通过临时当前用户信任解决这一兼容问题。
- 如果 Firefox 被强制结束，重新运行一次启动器即可清理遗留的临时信任。
- 工具本身不收集或上传个人数据；Firefox 自身的隐私设置和数据实践仍然适用。
- 官方资源范围、命令行工具使用说明及问题反馈，请以学校入口 <https://scholar.edu.cn/> 为准。

详细边界见 [ABOUT.md](ABOUT.md)，脱敏架构说明见 [TECHNICAL.md](TECHNICAL.md)。

## 卸载

双击：

```text
Uninstall.cmd
```

卸载过程只删除 `%LOCALAPPDATA%\ScholarFirefoxTool` 和由本工具遗留的临时信任，不修改系统 Firefox 主配置。

## 公开信息边界

仓库只保留通用实现和已脱敏说明，不公开具体网络出口、网关地址、证书指纹、内部映射或原始逆向记录。请勿在 Issue、Pull Request 或提交中附带个人配置、Cookie、账号信息或校园网内部资料。

## 构建

要求 Windows PowerShell 5.1 或更高版本：

```powershell
.\build.ps1
```

输出位于：

```text
dist\ScholarFirefoxTool-<version>.zip
```

## 项目信息

- 项目说明：[ABOUT.md](ABOUT.md)
- 脱敏技术概览：[TECHNICAL.md](TECHNICAL.md)
- 许可证：[MIT](LICENSE)

---

**Scholar Firefox Tool** 以清晰、隔离、可恢复的方式复用 Firefox 的既有能力，而不是构建另一个封闭浏览器。
