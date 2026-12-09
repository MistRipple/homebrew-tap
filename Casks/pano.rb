cask "pano" do
  version "0.1.12"
  sha256 "ce2eb16327036b857ae7cf56749382f9a0257f2a32ccb60c571e4ca18866cee7"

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
