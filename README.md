# Asspp

**The Ultimate Multi-Region App Store Manager.**

Asspp is a client for people who manage **multiple Apple IDs** across **different countries and regions**. Switch stores instantly, download apps from anywhere, and manage your IPA library without logging out of your device.

[简体中文 🇨🇳](./Resources/i18n/zh-Hans/README.md)

> **About this fork.** The original [Lakr233/Asspp](https://github.com/Lakr233/Asspp) was archived on 2026-11-18, after the App Store started requiring device attestation (around 2026-11-06) and its own Store client stopped working. This fork keeps Asspp working on iOS by running sign-in, license acquisition and downloads through [ipatool](https://github.com/majd/ipatool)'s Store engine. Every push to `main` is built and released automatically.

![Preview](./Resources/Screenshots/Apptisan_Asspp.png)

## ✨ Why Asspp?

- **🌍 Multi-Region Access**: Browse and search the US, Japan, China, or any other App Store region. No more switching system accounts just to check an app.
- **👥 Multi-Account Support**: Add unlimited Apple IDs. Asspp uses the right account for the store you are browsing.
- **🎟 Free App Licenses**: Acquire licenses for free apps your account does not own yet, including accepting updated App Store terms.
- **📦 IPA Management**: Download official, signed IPAs directly from Apple's servers for backup or sideloading.
- **⏪ History Versions**: Find and download previous releases of an app.

## 📥 Installation (iOS)

### Option 1: SideStore source (recommended)

Add this source in SideStore (**Sources → +**), then install Asspp from it. SideStore shows new versions as they are released.

```
https://github.com/tirls/Asspp/releases/latest/download/sidestore.json
```

AltStore accepts the same source.

### Option 2: Install the IPA yourself

1. Download the latest IPA: [Asspp.ipa](https://github.com/tirls/Asspp/releases/latest/download/Asspp.ipa) (all versions are on [Releases](https://github.com/tirls/Asspp/releases)).
2. Sign and install it with SideStore, AltStore, TrollStore or another signing tool. The IPA is unsigned.

### First launch

The first sign-in downloads the Apple components that ipatool needs to answer the Store's device checks (several hundred MB, read from Apple's macOS restore image), showing the amount downloaded and the speed. To get it out of the way on Wi-Fi, use **Settings → Apple Components → Download Now** before adding an account. The components are cached afterwards (about 78 MB); iOS may remove them when storage runs low, and they download again when needed.

### Installing downloaded apps from Asspp

Asspp installs the IPAs it downloads through a small HTTPS server on the device (`localhost.tirls.cn`, which resolves to `127.0.0.1`). iOS requires that server to use a trusted certificate, so trust Asspp's certificate once:

1. Asspp → **Settings → Install Certificate**, then install the downloaded profile in iOS **Settings**.
2. iOS **Settings → General → About → Certificate Trust Settings**: turn on full trust for **Asspp Local CA &lt;date&gt;** (the name is shown in Asspp's Settings).

The certificate is created on your device; its private key never leaves the device keychain and it is only valid for `localhost.tirls.cn`. Details: [LOCAL_CERTIFICATES.md](./Resources/Document/LOCAL_CERTIFICATES.md).

### Upgrading from Asspp 4.3.1 or earlier, or the original Asspp

Since 4.3.2 the app's bundle ID is `io.github.tirls.Asspp` (was `wiki.qaq.Asspp`), so iOS treats it as a new app and nothing carries over. Once:

1. In the **old** Asspp, open Settings and copy the **Device GUID**. Share any downloaded IPAs you want to keep.
2. In SideStore, delete the old Asspp, then install Asspp again from the source above.
3. In the new Asspp, Settings → **Edit Device GUID** and paste the old GUID, so Apple keeps seeing the same device.
4. Add your accounts again. The first sign-in downloads the Apple components again.
5. iOS Settings → General → **VPN & Device Management**: remove the old **Asspp Local Installation CA** profile, then trust the new certificate as described above.

## 🖥 macOS

No macOS build is released. The macOS app does not include the ipatool engine yet, so sign-in, licenses and downloads would fail there. The macOS code still builds (`Resources/Scripts/compile.release.osx.sh`) for future work.

## 🛠 Requirements

- **iOS**: iOS 17.0 or later.
- **Apple ID**: Required to communicate with App Store APIs.

## ⚙️ How it works

| Part | Handled by |
|---|---|
| Sign-in, license acquisition, download resolution, version history | ipatool, linked into the iOS app as a Go library (`IPAToolBridge/`). ipatool runs Apple's own AppleMediaServices code in the Unicorn emulator to produce the Store's device attestation. |
| Search and app lookup | Apple's public iTunes Search / Lookup API via ApplePackage. No account or device attestation is involved. |
| Downloading the IPA, resuming, progress, writing licenses (`sinf`) and metadata into the IPA | Asspp itself. |

Details: [IPATOOL_BRIDGE.md](./Resources/Document/IPATOOL_BRIDGE.md).

The Swift packages that come from the original author's GitHub account are mirrored to forks under [tirls](https://github.com/tirls) (`Asspp.xcworkspace/xcshareddata/swiftpm/configuration/mirrors.json`), so builds do not depend on those repositories staying online.

## 🔢 Versions and releases

- The version comes from `Configuration/Version.xcconfig`. Every new commit on `main` adds one to the patch number (4.3.0, 4.3.1, …), and the build number counts the commits on `main`. **Settings → About** shows both, for example `4.3.2 (171)`, together with the linked ipatool revision.
- Every push to `main` publishes a release `v<version>` with `Asspp.ipa` and `sidestore.json`.
- A weekly workflow checks ipatool for updates and opens a pull request that pins the new revision, along with its build result.
- CI caches Unicorn, Go and Swift package downloads between builds; the app itself is always compiled from scratch.

### Branches

| Branch | Contents |
|---|---|
| `main` | This fork: ipatool engine, automatic versions and releases |
| `upstream-main` | The original Asspp 4.2.2, unchanged, as last released by Lakr233 |

## 🚨 Special Notice

Asspp talks to the same App Store protocol as `ipatool`. Apple has tightened it several times; the latest change (device attestation, November 2026) broke the original Asspp and is handled here through ipatool. **If Apple changes the protocol again, this fork can only recover once ipatool does.**

**⚠️ Important Security Warnings:**
1. **Protect your GUID:** Treat your device GUID as a highly sensitive password. Never share it.
2. **Do NOT use your primary Apple ID:** Use a secondary account with this tool. If Apple bans the account, it could in theory lead to an Activation Lock you cannot remove (no confirmed cases, but there is no guarantee).

## ⚠️ Disclaimer

This project is for educational and research purposes only. It is not affiliated with Apple Inc. Use at your own risk.

## 🥰 Acknowledgments

- [Lakr233/Asspp](https://github.com/Lakr233/Asspp) and [ApplePackage](https://github.com/Lakr233/ApplePackage) by Lakr Aream, the original project
- [ipatool](https://github.com/majd/ipatool) by Majd Alfhaily
- [Unicorn](https://github.com/unicorn-engine/unicorn) (TCI interpreter build from [Naville/unicorn](https://github.com/Naville/unicorn))

## 📄 License

Asspp is MIT licensed. See [LICENSE](./LICENSE). iOS release builds also link ipatool (MIT) and Unicorn (GPLv2); the complete source for those builds, including the bridge and build scripts, is in this repository.

---

Copyright © 2025 Lakr Aream. Fork changes © 2026 tirls. Released under the MIT License.
