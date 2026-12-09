cask "velo" do
  version "0.1.7"
  sha256 "842a748c54efb2e5134fdb443d5dd5dad010a24d957ab304ee31946e75331f65"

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
    Velo is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Velo.app

    If you set Velo as your default image/video viewer, restore macOS defaults
    before uninstalling so Finder file associations do not point to a removed app.
  EOS
end
