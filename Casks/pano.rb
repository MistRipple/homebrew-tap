cask "pano" do
  version "0.1.11"
  sha256 "0d68afee8e0e590e6c5cdd129cb0708ede394cfe8fdad09fa4292dd6b4ac9dda"

  url "https://github.com/MistRipple/pano-releases/releases/download/v#{version}/Pano-v#{version}-arm64.zip"
  name "Pano"
  desc "Ultra-lightweight classic native macOS Launchpad in pure Rust"
  homepage "https://github.com/MistRipple/pano-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Pano.app"

  uninstall launchctl: "dev.pano.launcher",
            quit:      "dev.pano.launcher"

  zap trash: [
    "~/Library/Application Support/Pano",
    "~/Library/LaunchAgents/dev.pano.launcher.plist",
    "~/Library/Preferences/dev.pano.launcher.plist",
  ]

  caveats <<~EOS
    Pano is currently ad-hoc signed (not Apple-notarized).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Pano.app

    Drag Pano from /Applications into your Dock to toggle Launchpad with one click.
  EOS
end
