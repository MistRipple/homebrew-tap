# MistRipple Homebrew Tap

**简体中文** | [English](#english)

MistRipple 原生 macOS 应用官方 Homebrew Tap 索引仓库（仅托管 Cask 配方文件，各应用的安装包与公开问题反馈位于各自独立的 `*-releases` 仓库）。

**macOS 13 及以上 · Apple Silicon 与 Intel**

9 款应用都通过同一个 Universal 2 安装包支持两种芯片。macOS 会自动选择本机架构。从旧版 arm64 迁移时，请先退出应用，再执行 Homebrew 升级或使用产品发行页的通用 DMG。

MistHub 已通过 Apple 公证。其余 8 款应用使用 MistRipple 自签名，未经 Apple 公证，首次启动可能受到系统限制。

## 已收录应用

| 应用 | 简介 | 主页与反馈 | 安装命令 |
| :--- | :--- | :--- | :--- |
| **MistHub** | 纯 Rust 编写的轻量级原生 macOS Rust 应用商店与管理器 | [MistRipple/misthub-releases](https://github.com/MistRipple/misthub-releases) | `brew install --cask MistRipple/tap/misthub` |
| **Velo** | 纯 Rust 编写的极速原生 macOS 照片与常规视频查看器 | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |
| **Pano** | 纯 Rust 编写的极简轻量经典 macOS 启动台（Launchpad） | [MistRipple/pano-releases](https://github.com/MistRipple/pano-releases) | `brew install --cask MistRipple/tap/pano` |
| **Meno** | 以 Rust 为核心的极致轻量原生 macOS 访达右键「新建文件」工具 | [MistRipple/meno-releases](https://github.com/MistRipple/meno-releases) | `brew install --cask MistRipple/tap/meno` |
| **Capo** | 纯 Rust 编写的原生 macOS 截图、贴图、滚动长截图与录屏套件 | [MistRipple/capo-releases](https://github.com/MistRipple/capo-releases) | `brew install --cask MistRipple/tap/capo` |
| **Reko** | 纯 Rust 编写的原生 macOS 剪贴板历史工具，支持拼音检索与离线图片 OCR 搜字 | [MistRipple/reko-releases](https://github.com/MistRipple/reko-releases) | `brew install --cask MistRipple/tap/reko` |
| **Zipo** | 以 Rust 为核心的原生 macOS 归档预览、智能解压与 AES-256 加密压缩工具（独立访达右键扩展） | [MistRipple/zipo-releases](https://github.com/MistRipple/zipo-releases) | `brew install --cask MistRipple/tap/zipo` |
| **Tido** | 纯 Rust 编写的轻量级原生 macOS 磁盘空间分析与安全清理工具（零预选 + 默认废纸篓 + Ed25519 自更新） | [MistRipple/tido-releases](https://github.com/MistRipple/tido-releases) | `brew install --cask MistRipple/tap/tido` |
| **Sifto** | 纯 Rust 编写的原生 macOS 全盘极速文件名搜索工具（列式 mmap 快照 + 拼音检索 + Ed25519 自更新） | [MistRipple/sifto-releases](https://github.com/MistRipple/sifto-releases) | `brew install --cask MistRipple/tap/sifto` |

## 安装、升级与卸载

以 Tido 为例。将命令中的 `tido` 换成上表中对应的 Cask 名称。首次安装时只需信任要使用的那一款应用。

```bash
brew tap MistRipple/tap
brew trust --cask mistripple/tap/tido
brew install --cask mistripple/tap/tido
```

升级用 `brew upgrade --cask mistripple/tap/tido`，卸载用 `brew uninstall --cask mistripple/tap/tido`。如需保留偏好设置和本地历史记录，请勿使用 `--zap`。

---

<a id="english"></a>

## English

Official Homebrew Tap index for native macOS apps by MistRipple (pure Cask index; release binaries and public issue trackers live in each app's dedicated `*-releases` repository).

**macOS 13 or later · Apple Silicon and Intel**

All nine casks use Universal 2 binaries. macOS selects the native architecture automatically. For the first upgrade from an arm64-only build, quit the app and use Homebrew or the Universal 2 DMG on its release page.

MistHub is notarized by Apple. The other eight apps are self-signed by MistRipple without Apple notarization. macOS may restrict first launch.

### Available Casks

| App | Description | Homepage & Issues | Install |
| :--- | :--- | :--- | :--- |
| **MistHub** | Lightweight pure-Rust macOS native app store for curated Rust utilities | [MistRipple/misthub-releases](https://github.com/MistRipple/misthub-releases) | `brew install --cask MistRipple/tap/misthub` |
| **Velo** | Ultra-fast native macOS photo & video viewer in pure Rust | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |
| **Pano** | Ultra-lightweight classic native macOS Launchpad in pure Rust | [MistRipple/pano-releases](https://github.com/MistRipple/pano-releases) | `brew install --cask MistRipple/tap/pano` |
| **Meno** | Native macOS Finder right-click New File menu with a Rust core | [MistRipple/meno-releases](https://github.com/MistRipple/meno-releases) | `brew install --cask MistRipple/tap/meno` |
| **Capo** | Native macOS screenshot, annotation, pin, scrolling capture & screen recorder in pure Rust | [MistRipple/capo-releases](https://github.com/MistRipple/capo-releases) | `brew install --cask MistRipple/tap/capo` |
| **Reko** | Native macOS clipboard history manager with offline Vision OCR in pure Rust | [MistRipple/reko-releases](https://github.com/MistRipple/reko-releases) | `brew install --cask MistRipple/tap/reko` |
| **Zipo** | Native macOS archive previewer, smart extractor & AES-256 compressor with a Rust core | [MistRipple/zipo-releases](https://github.com/MistRipple/zipo-releases) | `brew install --cask MistRipple/tap/zipo` |
| **Tido** | Lightweight native macOS disk analyzer and safe cleanup utility in pure Rust | [MistRipple/tido-releases](https://github.com/MistRipple/tido-releases) | `brew install --cask MistRipple/tap/tido` |
| **Sifto** | Native macOS instant file search engine in pure Rust | [MistRipple/sifto-releases](https://github.com/MistRipple/sifto-releases) | `brew install --cask MistRipple/tap/sifto` |

### Install, upgrade and uninstall

This example uses Tido. Substitute the cask name in the table to install another app. Trust only the cask you intend to use.

```bash
brew tap MistRipple/tap
brew trust --cask mistripple/tap/tido
brew install --cask mistripple/tap/tido
```

To upgrade, run `brew upgrade --cask mistripple/tap/tido`. To uninstall, run `brew uninstall --cask mistripple/tap/tido`. Omit `--zap` to retain settings and local history.
