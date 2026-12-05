# MistRipple Homebrew Tap

Official Homebrew Tap index for native macOS apps by MistRipple.

## Available Casks

| App | Description | Homepage & Issues | Install |
| :--- | :--- | :--- | :--- |
| **Velo** | Ultra-fast native macOS photo & video viewer in pure Rust | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |
| **Pano** | Ultra-lightweight classic native macOS Launchpad in pure Rust | [MistRipple/pano-releases](https://github.com/MistRipple/pano-releases) | `brew install --cask MistRipple/tap/pano` |

## Usage (Homebrew 7+)

```bash
# 1. Add tap once
brew tap MistRipple/tap

# 2. Trust only the specific cask you want (minimal privilege)
brew trust --cask mistripple/tap/velo
# or:
brew trust --cask mistripple/tap/pano

# 3. Install
brew install --cask MistRipple/tap/velo
# or:
brew install --cask MistRipple/tap/pano

# 4. For ad-hoc signed apps (until Apple notarization is added)
xattr -dr com.apple.quarantine /Applications/Velo.app
# or:
xattr -dr com.apple.quarantine /Applications/Pano.app
```

## Upgrade

```bash
brew upgrade --cask velo && xattr -dr com.apple.quarantine /Applications/Velo.app
brew upgrade --cask pano && xattr -dr com.apple.quarantine /Applications/Pano.app
```
