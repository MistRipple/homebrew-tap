cask "pano" do
  version "0.1.20"
  sha256 "8a99efcb62f12563d980f21fac6b1ac93607cc4c6b1893525680aed73be61aad"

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
