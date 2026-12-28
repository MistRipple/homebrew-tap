cask "meno" do
  version "0.3.5"
  sha256 "275a7728471cc6e6d2617c0162f124068cb74c7331a99516d8d0ab84840b0aad"

  url "https://github.com/MistRipple/meno-releases/releases/download/v#{version}/Meno-v#{version}-universal.zip"
  name "Meno"
  desc "Native macOS Finder right-click New File menu in Rust"
  homepage "https://github.com/MistRipple/meno-releases"

  depends_on macos: :ventura

  app "Meno.app"

  zap trash: [
    "~/Library/Preferences/dev.meno.app.plist",
    "~/Library/Application Support/Meno",
    "~/Library/LaunchAgents/dev.meno.app.helper.plist",
  ]

  caveats <<~EOS
    Meno is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
    Launch Meno once to register its Finder Sync extension. If the Desktop menu does not refresh after enabling it, relaunch Finder.
  EOS
end
