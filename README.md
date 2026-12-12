# MistRipple Homebrew Tap

**简体中文** | [English](#english)

MistRipple 原生 macOS 应用官方 Homebrew Tap 索引仓库（仅托管 Cask 配方文件，各应用的安装包与公开问题反馈位于各自独立的 `*-releases` 仓库）。

## 已收录应用

| 应用 | 简介 | 主页与反馈 | 安装命令 |
| :--- | :--- | :--- | :--- |
| **MistHub** | 纯 Rust 编写的轻量级原生 macOS Rust 应用商店与管理器 | [MistRipple/misthub-releases](https://github.com/MistRipple/misthub-releases) | `brew install --cask MistRipple/tap/misthub` |
| **Velo** | 纯 Rust 编写的极速原生 macOS 照片与常规视频查看器 | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |
| **Pano** | 纯 Rust 编写的极简轻量经典 macOS 启动台（Launchpad） | [MistRipple/pano-releases](https://github.com/MistRipple/pano-releases) | `brew install --cask MistRipple/tap/pano` |
| **Meno** | 纯 Rust 编写的极致轻量原生 macOS 访达右键「新建文件」工具 | [MistRipple/meno-releases](https://github.com/MistRipple/meno-releases) | `brew install --cask MistRipple/tap/meno` |
| **Capo** | 纯 Rust 编写的原生 macOS 截图、贴图、滚动长截图与录屏套件 | [MistRipple/capo-releases](https://github.com/MistRipple/capo-releases) | `brew install --cask MistRipple/tap/capo` |
| **Reko** | 纯 Rust 编写的原生 macOS 剪贴板历史工具，支持拼音检索与离线图片 OCR 搜字 | [MistRipple/reko-releases](https://github.com/MistRipple/reko-releases) | `brew install --cask MistRipple/tap/reko` |
| **Zipo** | 纯 Rust 编写的原生 macOS 归档预览、智能解压与 AES-256 加密压缩工具（独立访达右键扩展） | [MistRipple/zipo-releases](https://github.com/MistRipple/zipo-releases) | `brew install --cask MistRipple/tap/zipo` |
| **Tido** | 纯 Rust 编写的轻量级原生 macOS 磁盘空间分析与安全清理工具（零预选 + 默认废纸篓 + Ed25519 自更新） | [MistRipple/tido-releases](https://github.com/MistRipple/tido-releases) | `brew install --cask MistRipple/tap/tido` |

## 安装方式（Homebrew 7+）

```bash
# 1. 添加 Tap（仅首次需要）
brew tap MistRipple/tap

# 2. 按最小权限单独信任需要安装的应用
brew trust --cask mistripple/tap/misthub
# 或：
brew trust --cask mistripple/tap/velo
brew trust --cask mistripple/tap/pano
brew trust --cask mistripple/tap/meno
brew trust --cask mistripple/tap/capo
brew trust --cask mistripple/tap/reko
brew trust --cask mistripple/tap/zipo
brew trust --cask mistripple/tap/tido

# 3. 安装应用
brew install --cask MistRipple/tap/misthub
# 或：
brew install --cask MistRipple/tap/velo
brew install --cask MistRipple/tap/pano
brew install --cask MistRipple/tap/meno
brew install --cask MistRipple/tap/capo
brew install --cask MistRipple/tap/reko
brew install --cask MistRipple/tap/zipo
brew install --cask MistRipple/tap/tido

# 4. 清除隔离标记（当前为免费本地签名，暂未接入 Apple 公证）
xattr -dr com.apple.quarantine /Applications/MistHub.app
# 或：
xattr -dr com.apple.quarantine /Applications/Velo.app
xattr -dr com.apple.quarantine /Applications/Pano.app
xattr -dr com.apple.quarantine /Applications/Meno.app
xattr -dr com.apple.quarantine /Applications/Capo.app
xattr -dr com.apple.quarantine /Applications/Reko.app
xattr -dr com.apple.quarantine /Applications/Zipo.app
xattr -dr com.apple.quarantine /Applications/Tido.app
```

## 升级

```bash
brew upgrade --cask misthub && xattr -dr com.apple.quarantine /Applications/MistHub.app
brew upgrade --cask velo && xattr -dr com.apple.quarantine /Applications/Velo.app
brew upgrade --cask pano && xattr -dr com.apple.quarantine /Applications/Pano.app
brew upgrade --cask meno && xattr -dr com.apple.quarantine /Applications/Meno.app
brew upgrade --cask capo && xattr -dr com.apple.quarantine /Applications/Capo.app
brew upgrade --cask reko && xattr -dr com.apple.quarantine /Applications/Reko.app
brew upgrade --cask zipo && xattr -dr com.apple.quarantine /Applications/Zipo.app
brew upgrade --cask tido && xattr -dr com.apple.quarantine /Applications/Tido.app
```

## 卸载

```bash
brew uninstall --cask misthub
brew uninstall --cask velo
brew uninstall --cask pano
brew uninstall --cask meno
brew uninstall --cask capo
brew uninstall --cask reko
brew uninstall --cask zipo
brew uninstall --cask tido
```

> 提示：如果曾将 **Velo** 设为系统默认图片/视频打开方式，卸载前请先恢复系统默认关联（预览 / QuickTime）。

---

<a id="english"></a>

## English

Official Homebrew Tap index for native macOS apps by MistRipple (pure Cask index; release binaries and public issue trackers live in each app's dedicated `*-releases` repository).

### Available Casks

| App | Description | Homepage & Issues | Install |
| :--- | :--- | :--- | :--- |
| **MistHub** | Lightweight pure-Rust macOS native app store for curated Rust utilities | [MistRipple/misthub-releases](https://github.com/MistRipple/misthub-releases) | `brew install --cask MistRipple/tap/misthub` |
| **Velo** | Ultra-fast native macOS photo & video viewer in pure Rust | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |
| **Pano** | Ultra-lightweight classic native macOS Launchpad in pure Rust | [MistRipple/pano-releases](https://github.com/MistRipple/pano-releases) | `brew install --cask MistRipple/tap/pano` |
| **Meno** | Native macOS Finder right-click New File menu in pure Rust | [MistRipple/meno-releases](https://github.com/MistRipple/meno-releases) | `brew install --cask MistRipple/tap/meno` |
| **Capo** | Native macOS screenshot, annotation, pin, scrolling capture & screen recorder in pure Rust | [MistRipple/capo-releases](https://github.com/MistRipple/capo-releases) | `brew install --cask MistRipple/tap/capo` |
| **Reko** | Native macOS clipboard history manager with offline Vision OCR in pure Rust | [MistRipple/reko-releases](https://github.com/MistRipple/reko-releases) | `brew install --cask MistRipple/tap/reko` |
| **Zipo** | Native macOS archive previewer, smart extractor & AES-256 compressor in pure Rust | [MistRipple/zipo-releases](https://github.com/MistRipple/zipo-releases) | `brew install --cask MistRipple/tap/zipo` |
| **Tido** | Lightweight native macOS disk analyzer and safe cleanup utility in pure Rust | [MistRipple/tido-releases](https://github.com/MistRipple/tido-releases) | `brew install --cask MistRipple/tap/tido` |

### Usage (Homebrew 7+)

```bash
# 1. Add tap once
brew tap MistRipple/tap

# 2. Trust only the specific cask you want (minimal privilege)
brew trust --cask mistripple/tap/misthub
# or:
brew trust --cask mistripple/tap/velo
brew trust --cask mistripple/tap/pano
brew trust --cask mistripple/tap/meno
brew trust --cask mistripple/tap/capo
brew trust --cask mistripple/tap/reko
brew trust --cask mistripple/tap/zipo
brew trust --cask mistripple/tap/tido

# 3. Install
brew install --cask MistRipple/tap/misthub
# or:
brew install --cask MistRipple/tap/velo
brew install --cask MistRipple/tap/pano
brew install --cask MistRipple/tap/meno
brew install --cask MistRipple/tap/capo
brew install --cask MistRipple/tap/reko
brew install --cask MistRipple/tap/zipo
brew install --cask MistRipple/tap/tido

# 4. Clear quarantine for ad-hoc signed builds (until Apple notarization is added)
xattr -dr com.apple.quarantine /Applications/MistHub.app
# or:
xattr -dr com.apple.quarantine /Applications/Velo.app
xattr -dr com.apple.quarantine /Applications/Pano.app
xattr -dr com.apple.quarantine /Applications/Meno.app
xattr -dr com.apple.quarantine /Applications/Capo.app
xattr -dr com.apple.quarantine /Applications/Reko.app
xattr -dr com.apple.quarantine /Applications/Zipo.app
xattr -dr com.apple.quarantine /Applications/Tido.app
```

### Upgrade

```bash
brew upgrade --cask misthub && xattr -dr com.apple.quarantine /Applications/MistHub.app
brew upgrade --cask velo && xattr -dr com.apple.quarantine /Applications/Velo.app
brew upgrade --cask pano && xattr -dr com.apple.quarantine /Applications/Pano.app
brew upgrade --cask meno && xattr -dr com.apple.quarantine /Applications/Meno.app
brew upgrade --cask capo && xattr -dr com.apple.quarantine /Applications/Capo.app
brew upgrade --cask reko && xattr -dr com.apple.quarantine /Applications/Reko.app
brew upgrade --cask zipo && xattr -dr com.apple.quarantine /Applications/Zipo.app
brew upgrade --cask tido && xattr -dr com.apple.quarantine /Applications/Tido.app
```

### Uninstall

```bash
brew uninstall --cask misthub
brew uninstall --cask velo
brew uninstall --cask pano
brew uninstall --cask meno
brew uninstall --cask capo
brew uninstall --cask reko
brew uninstall --cask zipo
brew uninstall --cask tido
```

> Note: If you configured **Velo** as your default image/video viewer, restore macOS defaults before uninstalling so Finder file associations do not point to a removed app.
