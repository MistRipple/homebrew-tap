cask "meno" do
  version "0.3.4"
  sha256 "fae28c72b7d44e8fe7e782b6e9103e377e61a22abae70461ce6ce34df8e24d70"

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
