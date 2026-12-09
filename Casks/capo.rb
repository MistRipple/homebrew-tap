cask "capo" do
  version "0.1.2"
  sha256 "2a0487f2ffaa41411d387c8b551ceedb9676d95e190eda2ddd059bd6d7243e21"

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
    Capo is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Capo.app

    If upgrading from an older ad-hoc build and Screen Recording stops working,
    uncheck and re-check Capo once in System Settings > Privacy & Security > Screen & System Audio Recording
    (subsequent updates signed with the same certificate preserve permissions).
  EOS
end
