cask "pano" do
  version "0.1.15"
  sha256 "842c785e5b7cb0e4e15101982eb432a1dfeecefbe8e29a8ce3aa9b8a6f119ba8"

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
    Pano is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Pano.app

    Drag Pano from /Applications into your Dock to toggle Launchpad with one click.
  EOS
end
