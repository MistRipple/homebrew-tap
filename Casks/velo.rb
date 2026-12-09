cask "velo" do
  version "0.1.6"
  sha256 "3f9d507f185261b879a0011c515bcd964fc2fb2291b7a855445466a7e373a4d0"

  url "https://github.com/MistRipple/velo-releases/releases/download/v#{version}/Velo-v#{version}-arm64.zip"
  name "Velo"
  desc "Ultra-fast native macOS photo & video viewer in pure Rust"
  homepage "https://github.com/MistRipple/velo-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Velo.app"

  zap trash: [
    "~/Library/Preferences/dev.velo.viewer.plist",
  ]

  caveats <<~EOS
    Velo is currently ad-hoc signed (not Apple-notarized).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Velo.app

    If you set Velo as your default image/video viewer, restore macOS defaults
    before uninstalling so Finder file associations do not point to a removed app.
  EOS
end
