cask "velo" do
  version "0.1.8"
  sha256 "05d437dd1c53074478cad309b6c15e2670de33dd6e53c89270fa812f2d03a65d"

  url "https://github.com/MistRipple/velo-releases/releases/download/v#{version}/Velo-v#{version}-universal.zip"
  name "Velo"
  desc "Ultra-fast native macOS photo & video viewer in Rust"
  homepage "https://github.com/MistRipple/velo-releases"

  depends_on macos: :ventura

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
