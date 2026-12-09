cask "capo" do
  version "0.1.0"
  sha256 "e18cb2e736b58411583dea681f770432d38a9cbc45fbd2af0554e751bb07b66b"

  url "https://github.com/MistRipple/capo-releases/releases/download/v#{version}/Capo-v#{version}-arm64.zip"
  name "Capo"
  desc "Native macOS screenshot, annotation, pin, scrolling capture & screen recorder in pure Rust"
  homepage "https://github.com/MistRipple/capo-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Capo.app"

  uninstall launchctl: "dev.capo.app",
            quit:      "dev.capo.app"

  zap trash: [
    "~/Library/Application Support/Capo",
    "~/Library/Caches/dev.capo.app",
    "~/Library/LaunchAgents/dev.capo.app.plist",
    "~/Library/Preferences/dev.capo.app.plist",
  ]

  caveats <<~EOS
    Capo is currently ad-hoc signed (not Apple-notarized).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Capo.app

    If macOS Screen Recording permission stops working after an ad-hoc upgrade,
    uncheck and re-check Capo in System Settings > Privacy & Security > Screen & System Audio Recording.
  EOS
end
