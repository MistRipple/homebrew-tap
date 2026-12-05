# MistRipple Homebrew Tap

Official Homebrew Tap for macOS apps by MistRipple.

## Install Velo (Homebrew 7+)

```bash
# 1. Add tap and trust only the velo cask (minimal privilege)
brew tap MistRipple/tap
brew trust --cask mistripple/tap/velo

# 2. Install Velo
brew install --cask MistRipple/tap/velo

# 3. Required while ad-hoc signed (not yet Apple-notarized)
xattr -dr com.apple.quarantine /Applications/Velo.app
```

## Upgrade

```bash
brew upgrade --cask velo && xattr -dr com.apple.quarantine /Applications/Velo.app
```

## Uninstall

If you configured Velo as your default image/video viewer, restore macOS defaults before uninstalling:

```bash
brew uninstall --cask velo
```
