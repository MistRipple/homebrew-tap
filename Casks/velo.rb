cask "velo" do
  version "0.1.1"
  sha256 "48e1e7f5bb6780733519999184a9339e7734d8af5dd8848d41c8773785b5d5fe"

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
