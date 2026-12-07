# MistRipple Homebrew Tap

**简体中文** | [English](#english)

MistRipple 原生 macOS 应用官方 Homebrew Tap 索引仓库（仅托管 Cask 配方文件，各应用的安装包与公开问题反馈位于各自独立的 `*-releases` 仓库）。

## 已收录应用

| 应用 | 简介 | 主页与反馈 | 安装命令 |
| :--- | :--- | :--- | :--- |
| **Velo** | 纯 Rust 编写的极速原生 macOS 照片与常规视频查看器 | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |
| **Pano** | 纯 Rust 编写的极简轻量经典 macOS 启动台（Launchpad） | [MistRipple/pano-releases](https://github.com/MistRipple/pano-releases) | `brew install --cask MistRipple/tap/pano` |
| **Meno** | 纯 Rust 编写的极致轻量原生 macOS 访达右键「新建文件」工具 | [MistRipple/meno-releases](https://github.com/MistRipple/meno-releases) | `brew install --cask MistRipple/tap/meno` |

## 安装方式（Homebrew 7+）

```bash
# 1. 添加 Tap（仅首次需要）
brew tap MistRipple/tap

# 2. 按最小权限单独信任需要安装的应用
brew trust --cask mistripple/tap/velo
# 或：
brew trust --cask mistripple/tap/pano
# 或：
brew trust --cask mistripple/tap/meno

# 3. 安装应用
brew install --cask MistRipple/tap/velo
# 或：
brew install --cask MistRipple/tap/pano
# 或：
brew install --cask MistRipple/tap/meno

# 4. 清除隔离标记（当前为免费本地签名，暂未接入 Apple 公证）
xattr -dr com.apple.quarantine /Applications/Velo.app
# 或：
xattr -dr com.apple.quarantine /Applications/Pano.app
# 或：
xattr -dr com.apple.quarantine /Applications/Meno.app
```

## 升级

```bash
brew upgrade --cask velo && xattr -dr com.apple.quarantine /Applications/Velo.app
brew upgrade --cask pano && xattr -dr com.apple.quarantine /Applications/Pano.app
brew upgrade --cask meno && xattr -dr com.apple.quarantine /Applications/Meno.app
```

## 卸载

```bash
brew uninstall --cask velo
brew uninstall --cask pano
brew uninstall --cask meno
```

> 提示：如果曾将 **Velo** 设为系统默认图片/视频打开方式，卸载前请先恢复系统默认关联（预览 / QuickTime）。

---

<a id="english"></a>

## English

Official Homebrew Tap index for native macOS apps by MistRipple (pure Cask index; release binaries and public issue trackers live in each app's dedicated `*-releases` repository).

### Available Casks

| App | Description | Homepage & Issues | Install |
| :--- | :--- | :--- | :--- |
| **Velo** | Ultra-fast native macOS photo & video viewer in pure Rust | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |
| **Pano** | Ultra-lightweight classic native macOS Launchpad in pure Rust | [MistRipple/pano-releases](https://github.com/MistRipple/pano-releases) | `brew install --cask MistRipple/tap/pano` |
| **Meno** | Native macOS Finder right-click New File menu in pure Rust | [MistRipple/meno-releases](https://github.com/MistRipple/meno-releases) | `brew install --cask MistRipple/tap/meno` |

### Usage (Homebrew 7+)

```bash
# 1. Add tap once
brew tap MistRipple/tap

# 2. Trust only the specific cask you want (minimal privilege)
brew trust --cask mistripple/tap/velo
# or:
brew trust --cask mistripple/tap/pano
# or:
brew trust --cask mistripple/tap/meno

# 3. Install
brew install --cask MistRipple/tap/velo
# or:
brew install --cask MistRipple/tap/pano
# or:
brew install --cask MistRipple/tap/meno

# 4. Clear quarantine for ad-hoc signed builds (until Apple notarization is added)
xattr -dr com.apple.quarantine /Applications/Velo.app
# or:
xattr -dr com.apple.quarantine /Applications/Pano.app
# or:
xattr -dr com.apple.quarantine /Applications/Meno.app
```

### Upgrade

```bash
brew upgrade --cask velo && xattr -dr com.apple.quarantine /Applications/Velo.app
brew upgrade --cask pano && xattr -dr com.apple.quarantine /Applications/Pano.app
brew upgrade --cask meno && xattr -dr com.apple.quarantine /Applications/Meno.app
```

### Uninstall

```bash
brew uninstall --cask velo
brew uninstall --cask pano
brew uninstall --cask meno
```

> Note: If you configured **Velo** as your default image/video viewer, restore macOS defaults before uninstalling so Finder file associations do not point to a removed app.
