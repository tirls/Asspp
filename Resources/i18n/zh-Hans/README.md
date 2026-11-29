# Asspp

**多账号、多地区 App Store 管理工具。**

Asspp 专为需要管理**多个 Apple ID**、**跨区下载**的用户打造：在不同国家和地区的 App Store 之间随时切换，浏览、下载应用，管理 IPA，完全不用退出系统账号。

[English 🇺🇸](../../../README.md)

> **关于这个分支。** 原项目 [Lakr233/Asspp](https://github.com/Lakr233/Asspp) 已于 2026-11-18 归档。起因是 App Store 从 2026-11-06 前后开始要求设备认证，原项目自带的商店客户端随之失效。本分支在 iOS 上改用 [ipatool](https://github.com/majd/ipatool) 的商店引擎完成登录、获取许可证和下载，让 Asspp 继续可用。每次推送 `main` 都会自动构建并发布。

![Preview](../../../Resources/Screenshots/Apptisan_Asspp.png)

## ✨ 核心功能

- **🌍 全球商店漫游**：美区、日区、国区……一键切换，即刻浏览，不用再换系统账号。
- **👥 多账号**：支持添加任意多个 Apple ID，按你浏览的商店地区自动使用对应账号。
- **🎟 获取免费应用许可证**：为账号还没有拥有的免费应用获取许可证，包括自动接受更新后的 App Store 条款。
- **📦 IPA 下载与管理**：直接从 Apple 服务器下载官方签名的 IPA，用于备份或侧载。
- **⏪ 历史版本**：查询并下载应用的旧版本。

## 📥 安装（iOS）

### 方式一：SideStore 源（推荐）

在 SideStore 里添加这个源（**源 → +**），然后从源里安装 Asspp。之后有新版本时，SideStore 会提示更新。

```
https://github.com/tirls/Asspp/releases/latest/download/sidestore.json
```

AltStore 也可以使用同一个源。

### 方式二：自己签名安装 IPA

1. 下载最新的 IPA：[Asspp.ipa](https://github.com/tirls/Asspp/releases/latest/download/Asspp.ipa)（所有版本见 [Releases](https://github.com/tirls/Asspp/releases)）。
2. 用 SideStore、AltStore、TrollStore 或其他签名工具签名安装。IPA 未签名。

### 首次使用

第一次登录时会下载 Apple 组件（几百 MB，从 Apple 的 macOS 恢复镜像中读取，会显示已下载大小和速度），ipatool 需要它们来通过商店的设备认证。也可以在添加账号之前，连着 Wi-Fi 在 **设置 → Apple 组件 → 立即下载** 提前下好。下载后会缓存起来（约 78 MB）；存储空间不足时 iOS 可能会清除它们，需要时会自动重新下载。

### 用 Asspp 安装下载的 app

Asspp 通过手机上的一个本地 HTTPS 服务安装下载好的 IPA（域名 `localhost.tirls.cn`，解析到 `127.0.0.1`）。iOS 要求这个服务使用受信任的证书，所以需要信任一次 Asspp 的证书：

1. Asspp → **设置 → 安装证书**，然后在 iOS **设置** 里安装下载好的描述文件。
2. iOS **设置 → 通用 → 关于本机 → 证书信任设置**：打开 **Asspp Local CA &lt;日期&gt;** 的完全信任（证书名称在 Asspp 的设置里可以看到）。

这个证书是在你的手机上生成的，私钥只存在本机钥匙串里，并且只对 `localhost.tirls.cn` 有效。详见 [LOCAL_CERTIFICATES.md](../../../Resources/Document/LOCAL_CERTIFICATES.md)（英文）。

### 从 Asspp 4.3.1 及更早版本或原版 Asspp 升级

从 4.3.2 起，app 的 Bundle ID 改为 `io.github.tirls.Asspp`（原来是 `wiki.qaq.Asspp`），iOS 会把它当作一个新 app，原有数据不会带过来。只需要做一次：

1. 在**旧的** Asspp 里打开设置，复制**设备 GUID**。想保留的已下载 IPA 先分享出来保存。
2. 在 SideStore 里删除旧的 Asspp，再从上面的源重新安装。
3. 在新的 Asspp 里，设置 → **编辑设备 GUID**，粘贴旧的 GUID，这样 Apple 仍然认为是同一台设备。
4. 重新添加账号。首次登录会重新下载 Apple 组件。
5. iOS 设置 → 通用 → **VPN 与设备管理**：删除旧的 **Asspp Local Installation CA** 描述文件，再按上面的步骤信任新证书。

## 🖥 macOS

不再发布 macOS 版本。macOS 版还没有接入 ipatool 引擎，登录、获取许可证和下载都会失败。macOS 代码仍然保留，可以编译（`Resources/Scripts/compile.release.osx.sh`），留待以后适配。

## 🛠 系统要求

- **iOS**：iOS 17.0 或更高版本。
- **Apple ID**：需要登录才能访问 App Store API。

## ⚙️ 工作原理

| 部分 | 由谁完成 |
|---|---|
| 登录、获取许可证、解析下载、历史版本 | ipatool。它以 Go 库的形式链接进 iOS app（`IPAToolBridge/`），在 Unicorn 模拟器里运行 Apple 自己的 AppleMediaServices 代码，生成商店要求的设备认证。 |
| 搜索、应用信息查询 | 通过 ApplePackage 调用 Apple 公开的 iTunes Search / Lookup 接口，不需要账号，也不涉及设备认证。 |
| 下载 IPA、断点续传、进度显示、把许可证（`sinf`）和元数据写入 IPA | Asspp 自己完成。 |

详见 [IPATOOL_BRIDGE.md](../../../Resources/Document/IPATOOL_BRIDGE.md)（英文）。

来自原作者 GitHub 账号的 Swift 依赖包都已 fork 到 [tirls](https://github.com/tirls) 名下，并通过镜像配置（`Asspp.xcworkspace/xcshareddata/swiftpm/configuration/mirrors.json`）从这些 fork 拉取，即使原仓库下线也不影响构建。

## 🔢 版本与发布

- 版本号来自 `Configuration/Version.xcconfig`。`main` 上每多一个提交，patch 号加一（4.3.0、4.3.1……）；构建号是 `main` 上的提交数。**设置 → 关于** 会同时显示两者（例如 `4.3.2 (171)`）以及所用的 ipatool 版本。
- 每次推送 `main` 都会发布 `v<版本号>`，附带 `Asspp.ipa` 和 `sidestore.json`。
- 每周有一个工作流检查 ipatool 是否有更新；有更新就开一个 PR 锁定新版本，并附上构建结果。
- CI 会缓存 Unicorn、Go 和 Swift 依赖包，构建之间复用；app 本身每次都完整重新编译。

### 分支

| 分支 | 内容 |
|---|---|
| `main` | 本分支：ipatool 引擎，自动版本号与自动发布 |
| `upstream-main` | 原版 Asspp 4.2.2，即 Lakr233 发布的最后一个版本，未作改动 |

## 🚨 特别声明

Asspp 使用的 App Store 协议与 `ipatool` 相同。Apple 已多次收紧这套协议，最近一次（2026 年 11 月的设备认证）让原版 Asspp 失效，本分支借助 ipatool 解决了这个问题。**如果 Apple 再次修改协议，本分支只能等 ipatool 修复之后才能跟进。**

**⚠️ 重要安全提醒：**
1. **妥善保管 GUID：** 请把设备 GUID 当作密码一样保管，不要泄露给任何人。
2. **不要使用主力 Apple ID：** 请使用备用账号。如果账号被 Apple 封禁，理论上可能导致无法解除的激活锁（目前没有确认的案例，但无法保证）。

## ⚠️ 免责声明

本项目仅供学习和研究使用，与 Apple Inc. 无关。使用后果由用户自行承担。

## 🥰 鸣谢

- Lakr Aream 的原项目 [Lakr233/Asspp](https://github.com/Lakr233/Asspp) 和 [ApplePackage](https://github.com/Lakr233/ApplePackage)
- Majd Alfhaily 的 [ipatool](https://github.com/majd/ipatool)
- [Unicorn](https://github.com/unicorn-engine/unicorn)（使用 [Naville/unicorn](https://github.com/Naville/unicorn) 的 TCI 解释器版本）

## 📄 许可证

Asspp 使用 MIT 许可证，详见 [LICENSE](../../../LICENSE)。iOS 发布版本还链接了 ipatool（MIT）和 Unicorn（GPLv2）；这些构建的完整源码（包括 bridge 和构建脚本）都在本仓库中。

---

Copyright © 2025 Lakr Aream. Fork changes © 2026 tirls. Released under the MIT License.
