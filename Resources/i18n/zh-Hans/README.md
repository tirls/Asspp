<p align="center">
  <img src="../../../Asspp/App/Assets.xcassets/AppIcon.appiconset/appstorm_512.png" width="128" height="128" alt="App Storm 图标">
</p>

<h1 align="center">App Storm</h1>

<p align="center">
  <b>结合 Asspp 与 ipatool 的多账号、多地区 iOS 应用客户端。</b><br>
  跨区搜索，获取免费应用，下载官方签名的 IPA 和历史版本。
</p>

<p align="center">
  <a href="https://github.com/tirls/Asspp/releases/latest"><img src="https://img.shields.io/github/v/release/tirls/Asspp?label=release" alt="最新版本"></a>
  <img src="https://img.shields.io/badge/iOS-17.0%2B-blue" alt="iOS 17.0+">
  <a href="../../../LICENSE"><img src="https://img.shields.io/badge/license-MIT-green" alt="MIT 许可证"></a>
</p>

<p align="center">
  <a href="../../../README.md">English</a> · 简体中文
</p>

> **说明**：App Storm（原 `tirls/Asspp`）是基于 [Asspp](https://github.com/Lakr233/Asspp) 与 [ipatool](https://github.com/majd/ipatool) 深度整合演进而来的独立开源项目。如有问题请直接在本仓库提交 Issue，勿向上游仓库反馈。

---

## 功能

- **任意地区**：美区、日区、国区或其他任何地区的 App Store 都能搜，不用动手机上登录的 Apple ID。
- **多个账号**：可以添加任意多个 Apple ID，App Storm 会自动使用与当前商店地区对应的账号。
- **获取免费应用**：为账号还没有的免费应用获取许可证，需要时自动接受更新后的 App Store 条款。
- **官方签名 IPA**：下载 Apple 签名的原版 IPA，用于备份或侧载。
- **历史版本**：列出应用以前的版本，下载你需要的那一个。
- **直接安装**：通过本机的安装服务，在 App Storm 里直接安装下载好的 IPA。
- **中英双语**：整个界面支持简体中文和英文。

## 安装

### SideStore 源（推荐）

在 SideStore 里打开 **源 → +**，添加：

```
https://github.com/tirls/Asspp/releases/latest/download/sidestore.json
```

然后从这个源安装 App Storm。每次发布新版本，SideStore 都会提示更新。AltStore 也可以使用同一个源。

### IPA

下载 [AppStorm.ipa](https://github.com/tirls/Asspp/releases/latest/download/AppStorm.ipa)（所有版本见 [Releases](https://github.com/tirls/Asspp/releases)），用 SideStore、AltStore、TrollStore 或其他签名工具签名安装。IPA 未签名。

## 开始使用

### Apple 组件

第一次登录时会下载通过 App Store 设备检查所需的 Apple 组件。这些组件从 Apple 的 macOS 恢复镜像中读取（传输量几百 MB），App Storm 会显示已下载大小和速度。也可以在添加账号之前，连着 Wi-Fi 在 **设置 → Apple 组件 → 立即下载** 提前下好。下载后会缓存起来（约 78 MB）；如果 iOS 为了腾出空间清除了缓存，需要时会自动重新下载。

### 信任安装证书

App Storm 通过手机上的一个本地 HTTPS 服务安装 IPA，地址是 `localhost.tirls.cn`，这个域名解析到 `127.0.0.1`。iOS 只会从使用受信任证书的服务安装应用，所以需要信任一次 App Storm 的证书：

1. 在 App Storm 里打开 **设置 → 安装证书**，然后到 iOS **设置** 里安装下载好的描述文件。
2. 在 iOS **设置 → 通用 → 关于本机 → 证书信任设置** 里，打开 **App Storm Local CA &lt;日期&gt;** 的完全信任（准确名称可以在 App Storm 的设置里看到）。

这个证书是在你的手机上生成的，私钥只保存在本机钥匙串里，并且只能用于 `localhost.tirls.cn`。详见 [LOCAL_CERTIFICATES.md](../../../Resources/Document/LOCAL_CERTIFICATES.md)（英文）。

### 从 `tirls/Asspp` 升级

App Storm 保留了与 `tirls/Asspp`（4.3.2 及以上）相同的 Bundle ID（`io.github.tirls.Asspp`）、SideStore 源标识和本地 CA 钥匙串配置。老用户通过 SideStore 或 IPA 直接覆盖更新即可，账号、本地下载和已信任的证书都会完整保留。

### 从原版 Asspp（4.3.1 及更早）迁移

使用 Bundle ID `wiki.qaq.Asspp` 的版本（原版 Asspp 4.3.1 及更早）在 iOS 看来是另一个 app，数据不会带过来。只需要迁移一次：

1. 在旧 app 里打开设置，复制 **设备 GUID**。想保留的 IPA 先分享出来保存。
2. 删除旧 app，从上面的源安装 App Storm。
3. 在 App Storm 里打开 **设置 → 编辑设备 GUID**，粘贴旧的 GUID，这样 Apple 仍然认为是同一台设备。
4. 重新添加账号。
5. 在 iOS **设置 → 通用 → VPN 与设备管理** 里删除旧的 **Asspp Local Installation CA** 描述文件，再按上面的步骤信任新证书。

### 从 4.3.7 及更早版本更新

从 4.3.8 起，本地安装服务的域名改为 `localhost.tirls.cn`，会生成一个新证书。按上面的步骤安装并信任新证书（名称带有时间戳），然后在 **设置 → 通用 → VPN 与设备管理** 里删除之前的 **Asspp Local CA** 描述文件。账号和下载内容都会保留。

## 工作原理

| 部分 | 由谁完成 |
|---|---|
| 登录、获取许可证、获取下载地址、历史版本 | [ipatool](https://github.com/majd/ipatool)，以 Go 库的形式编译进 app（`IPAToolBridge/`）。它在 [Unicorn](https://github.com/unicorn-engine/unicorn) 模拟器里运行 Apple 的 AppleMediaServices 代码，生成 App Store 要求的设备认证。 |
| 搜索、应用详情 | Apple 公开的 iTunes Search / Lookup 接口，不需要账号。 |
| 下载、断点续传、进度显示、把许可证（`sinf`）和元数据写入 IPA | App Storm（基于 Asspp / ApplePackage）。 |
| 在手机上安装 | 本地 HTTPS 服务加 `itms-services://` 链接，证书在手机上生成。 |

更多细节见 [IPATOOL_BRIDGE.md](../../../Resources/Document/IPATOOL_BRIDGE.md)（英文）。

## 发布

- `main` 上的每个提交都由 GitHub Actions 构建，并发布为一个附带 `AppStorm.ipa` 和 `sidestore.json` 的 Release。
- 版本号来自 `Configuration/Version.xcconfig`，`main` 上每多一个提交，patch 号加一。**设置 → 关于** 会显示版本号、构建号和 ipatool 版本。
- 每周有一个工作流检查 ipatool 是否有更新，并开一个附带构建结果的 PR。

## 自行编译

需要装有 Xcode、Go 和 CMake 的 macOS。

```bash
cp Configuration/Developer.xcconfig.template Configuration/Developer.xcconfig   # 填入你的 Team ID
./Resources/Scripts/build.ipatool.sh                                             # 编译 ipatool 库
open Asspp.xcworkspace
```

CI 使用 `Resources/Scripts/compile.release.mobile.ci.sh` 构建发布用的 IPA。macOS 版仍然可以编译，但因为 ipatool 引擎目前只支持 iOS，所以不发布。

## 注意事项

- **请使用备用 Apple ID。** 如果账号被 Apple 停用，理论上可能导致无法解除的激活锁。目前没有确认的案例，但无法保证。
- **不要泄露设备 GUID。** 请像密码一样保管。
- **App Store 协议变化。** App Storm 依靠 ipatool 跟进 App Store 协议。如果 Apple 再次修改协议，App Storm 只能等 ipatool 修复之后才能跟进。

### 免责声明

本项目仅供学习、研究与个人备份使用。**App Storm 为独立开源项目，与 Apple Inc. 无任何关联，亦未获得其认可或赞助。**“App Store”、“iOS”、“Apple ID” 均为 Apple Inc. 的商标。使用风险由用户自行承担。

## 鸣谢

- 衍生自 [Lakr Aream](https://github.com/Lakr233) 创建的 [Asspp](https://github.com/Lakr233/Asspp) 与 [ApplePackage](https://github.com/Lakr233/ApplePackage)
- 核心协议能力来自 Majd Alfhaily 的 [ipatool](https://github.com/majd/ipatool)
- [Unicorn](https://github.com/unicorn-engine/unicorn)，使用 [Naville/unicorn](https://github.com/Naville/unicorn) 的 TCI 解释器分支

## 开源许可

App Storm 源码基于 [MIT License](../../../LICENSE) 开源，并保留原 Asspp 项目的版权声明。

预编译发布的 IPA 包含第三方组件，包括 **ipatool**（MIT）与 **Unicorn**（GPL-2.0），详见 [THIRD_PARTY_LICENSES.md](../../../THIRD_PARTY_LICENSES.md)。
