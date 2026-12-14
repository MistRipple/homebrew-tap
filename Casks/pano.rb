cask "pano" do
  version "0.1.17"
  sha256 "a17e10615d4bf6a895d8df07754e03842093b37324b7a4f762417eb62dc6ec9c"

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
