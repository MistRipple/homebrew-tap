cask "capo" do
  version "0.1.6"
  sha256 "3ab2b983cf8a27b7fbbcad13f4385cfa3c4ee4a04a0161e7148d79eaea144010"

  url "https://github.com/MistRipple/capo-releases/releases/download/v#{version}/Capo-v#{version}-universal.zip"
  name "Capo"
  desc "Native macOS screenshot, annotation, pin, scrolling capture & screen recorder in Rust"
  homepage "https://github.com/MistRipple/capo-releases"

  depends_on macos: :ventura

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
    Capo is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Capo.app

    If upgrading from an older ad-hoc build and Screen Recording stops working,
    uncheck and re-check Capo once in System Settings > Privacy & Security > Screen & System Audio Recording
    (subsequent updates signed with the same certificate preserve permissions).
  EOS
end
