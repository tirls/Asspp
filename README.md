<p align="center">
  <img src="./Asspp/App/Assets.xcassets/AppIcon.appiconset/appstorm_512.png" width="128" height="128" alt="App Storm icon">
</p>

<h1 align="center">App Storm</h1>

<p align="center">
  <b>Multi-account, multi-region iOS app client, combining Asspp and ipatool.</b><br>
  Search any storefront, claim free apps, download Apple-signed IPAs and older versions.
</p>

<p align="center">
  <a href="https://github.com/tirls/Asspp/releases/latest"><img src="https://img.shields.io/github/v/release/tirls/Asspp?label=release" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/iOS-17.0%2B-blue" alt="iOS 17.0+">
  <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-green" alt="MIT license"></a>
</p>

<p align="center">
  English · <a href="./Resources/i18n/zh-Hans/README.md">简体中文</a>
</p>

> **Note:** App Storm (formerly `tirls/Asspp`) is an independent open-source project built by combining [Asspp](https://github.com/Lakr233/Asspp) and [ipatool](https://github.com/majd/ipatool). Please report issues in this repository rather than to upstream projects.

---

## Features

- **Every region**: search the US, Japan, China or any other App Store region without touching the Apple ID on your device.
- **Multiple accounts**: add as many Apple IDs as you like; App Storm picks the account that matches the store you are in.
- **Free app licenses**: get free apps your account does not own yet, including accepting updated App Store terms.
- **Signed IPAs**: download the original, Apple-signed IPA for backup or sideloading.
- **Older versions**: list an app's previous releases and download the one you need.
- **Install on the device**: install downloaded IPAs straight from App Storm through a local install server.
- **Chinese and English**: the whole interface is available in both.

## Install

### SideStore source (recommended)

In SideStore, open **Sources → +** and add:

```
https://github.com/tirls/Asspp/releases/latest/download/sidestore.json
```

Then install App Storm from that source. SideStore offers each new release as an update. AltStore accepts the same source.

### IPA

Download [AppStorm.ipa](https://github.com/tirls/Asspp/releases/latest/download/AppStorm.ipa) (every version is on [Releases](https://github.com/tirls/Asspp/releases)) and sign it with SideStore, AltStore, TrollStore or any other signing tool. The IPA is unsigned.

## Getting started

### Apple components

The first sign-in downloads the Apple components needed to pass the App Store's device checks. They are read from Apple's macOS restore image (several hundred MB of transfer); App Storm shows the amount downloaded and the speed. To do it ahead of time on Wi-Fi, use **Settings → Apple Components → Download Now** before adding an account. The result is cached (about 78 MB); if iOS clears it to free space, it is downloaded again when needed.

### Trusting the install certificate

App Storm installs IPAs through a small HTTPS server on the device at `localhost.tirls.cn`, a name that resolves to `127.0.0.1`. iOS only installs from a server with a trusted certificate, so trust App Storm's certificate once:

1. In App Storm, **Settings → Install Certificate**, then install the downloaded profile in iOS **Settings**.
2. In iOS, **Settings → General → About → Certificate Trust Settings**, turn on full trust for **App Storm Local CA &lt;date&gt;** (App Storm's Settings shows the exact name).

The certificate is generated on your device. Its private key stays in the device keychain, and it can only be used for `localhost.tirls.cn`. Details: [LOCAL_CERTIFICATES.md](./Resources/Document/LOCAL_CERTIFICATES.md).

### Upgrading from `tirls/Asspp`

App Storm keeps the same bundle ID (`io.github.tirls.Asspp`), SideStore source identifier, and local CA keychain service as `tirls/Asspp` (4.3.2+). Existing users can update in place via SideStore or IPA without losing accounts, downloads, or their trusted local certificate.

### Moving from original Asspp (4.3.1 or earlier)

Builds that used the bundle ID `wiki.qaq.Asspp` (original Asspp 4.3.1 and earlier) are a different app as far as iOS is concerned, and their data does not carry over. To move once:

1. In the old app, open Settings and copy the **Device GUID**. Share any IPAs you want to keep.
2. Delete the old app and install App Storm from the source above.
3. In App Storm, **Settings → Edit Device GUID** and paste the old GUID, so Apple keeps seeing the same device.
4. Add your accounts again.
5. In iOS, **Settings → General → VPN & Device Management**, remove the old **Asspp Local Installation CA** profile, then trust the new certificate as described above.

### Updating from 4.3.7 or earlier

Since 4.3.8 the install server's name is `localhost.tirls.cn`, so a new local CA certificate is created. Install and trust it as described above (its name includes the timestamp), then remove the previous **Asspp Local CA** profile under **Settings → General → VPN & Device Management**. Accounts and downloads are kept.

## How it works

| Part | Handled by |
|---|---|
| Sign-in, licenses, download links, version history | [ipatool](https://github.com/majd/ipatool), built into the app as a Go library (`IPAToolBridge/`). It runs Apple's AppleMediaServices code in the [Unicorn](https://github.com/unicorn-engine/unicorn) emulator to produce the device attestation the App Store requires. |
| Search and app details | Apple's public iTunes Search / Lookup API. No account is involved. |
| Downloading, resuming, progress, writing the license (`sinf`) and metadata into the IPA | App Storm (based on Asspp / ApplePackage). |
| Installing on the device | A local HTTPS server and an `itms-services://` link, with a certificate created on the device. |

More: [IPATOOL_BRIDGE.md](./Resources/Document/IPATOOL_BRIDGE.md).

## Releases

- Every commit on `main` is built by GitHub Actions and published as a release with `AppStorm.ipa` and `sidestore.json`.
- The version comes from `Configuration/Version.xcconfig`, and every commit on `main` adds one to the patch number. **Settings → About** shows the version, the build number and the ipatool revision.
- A weekly workflow checks ipatool for updates and opens a pull request with the build result.

## Building

Requires macOS with Xcode, Go and CMake.

```bash
cp Configuration/Developer.xcconfig.template Configuration/Developer.xcconfig   # set your team ID
./Resources/Scripts/build.ipatool.sh                                             # build the ipatool library
open Asspp.xcworkspace
```

CI builds the release IPA with `Resources/Scripts/compile.release.mobile.ci.sh`. The macOS target still compiles but is not released, because the ipatool engine is iOS-only for now.

## Please note

- **Use a secondary Apple ID.** If Apple disables the account, it could in theory lead to an Activation Lock you cannot remove. No case is confirmed, but there is no guarantee.
- **Keep your Device GUID private.** Treat it like a password.
- **Store protocol changes.** App Storm relies on ipatool to keep up with App Store protocol changes. If Apple changes it again, App Storm can only follow once ipatool does.

### Disclaimer

This project is intended for educational, research, and personal backup purposes only. **App Storm is an independent open-source project and is not affiliated with, endorsed by, or sponsored by Apple Inc.** "App Store", "iOS", and "Apple ID" are trademarks of Apple Inc. Use at your own risk.

## Credits

- Based on [Asspp](https://github.com/Lakr233/Asspp) and [ApplePackage](https://github.com/Lakr233/ApplePackage) by [Lakr Aream](https://github.com/Lakr233)
- Powered by [ipatool](https://github.com/majd/ipatool) by Majd Alfhaily
- [Unicorn](https://github.com/unicorn-engine/unicorn), using the TCI interpreter build from [Naville/unicorn](https://github.com/Naville/unicorn)

## License

App Storm's source code is released under the [MIT License](./LICENSE), retaining the original copyright notice from Asspp.

Prebuilt IPA releases also bundle third-party components, including **ipatool** (MIT) and **Unicorn** (GPL-2.0). See [THIRD_PARTY_LICENSES.md](./THIRD_PARTY_LICENSES.md) for details.
