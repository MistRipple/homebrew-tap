cask "pano" do
  version "0.1.21"
  sha256 "d44e4c7a81763cb10bf1309318f429ffa4d072274ad5a00757fe675a1d4d9c96"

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
