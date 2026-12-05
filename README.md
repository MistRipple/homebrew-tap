# MistRipple Homebrew Tap

Official Homebrew Tap index for native macOS apps by MistRipple.

## Available Casks

| App | Description | Homepage & Issues | Install |
| :--- | :--- | :--- | :--- |
| **Velo** | Ultra-fast native macOS photo & video viewer in pure Rust | [MistRipple/velo-releases](https://github.com/MistRipple/velo-releases) | `brew install --cask MistRipple/tap/velo` |

## Usage (Homebrew 7+)

```bash
# 1. Add tap once
brew tap MistRipple/tap

# 2. Trust only the specific cask you want (minimal privilege)
brew trust --cask mistripple/tap/velo

# 3. Install
brew install --cask MistRipple/tap/velo

# 4. For ad-hoc signed apps (until Apple notarization is added)
xattr -dr com.apple.quarantine /Applications/Velo.app
```

## Upgrade

```bash
brew upgrade --cask velo && xattr -dr com.apple.quarantine /Applications/Velo.app
```
