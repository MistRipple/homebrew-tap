cask "capo" do
  version "0.1.13"
  sha256 "581fc1560cd234c92e735e658f9d8f86d605ca7d364d0f5c317a1cc69185904f"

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
    Capo is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
    If upgrading from an older ad-hoc build and Screen Recording stops working, uncheck and re-check Capo once in System Settings > Privacy & Security > Screen & System Audio Recording (subsequent updates signed with the same certificate preserve permissions).
  EOS
end
