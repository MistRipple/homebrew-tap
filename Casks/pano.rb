cask "pano" do
  version "0.1.19"
  sha256 "8ec8761dd6b416cf0bec2891889c3cb22225e9d2d0f64aff65f43f009ca335e0"

  url "https://github.com/MistRipple/pano-releases/releases/download/v#{version}/Pano-v#{version}-universal.zip"
  name "Pano"
  desc "Ultra-lightweight classic native macOS Launchpad in Rust"
  homepage "https://github.com/MistRipple/pano-releases"

  depends_on macos: :ventura

  app "Pano.app"

  uninstall launchctl: "dev.pano.launcher",
            quit:      "dev.pano.launcher"

  zap trash: [
    "~/Library/Application Support/Pano",
    "~/Library/LaunchAgents/dev.pano.launcher.plist",
    "~/Library/Preferences/dev.pano.launcher.plist",
  ]

  caveats <<~EOS
    Pano is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
    Drag Pano from /Applications into your Dock to toggle Launchpad with one click.
  EOS
end
