cask "velo" do
  version "0.1.2"
  sha256 "1790b8248c731ec41e2cc84404ad810d4b0a1f94a649e06d0e5c9dc4b283c661"

  url "https://github.com/MistRipple/homebrew-tap/releases/download/velo-v#{version}/Velo-v#{version}-arm64.zip"
  name "Velo"
  desc "Ultra-fast native macOS photo & video viewer in pure Rust"
  homepage "https://github.com/MistRipple/homebrew-tap"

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
