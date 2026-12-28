cask "velo" do
  version "0.1.11"
  sha256 "faf5d960ec63dc103d0bf70c4f47f0c3d56429f33774967992aa686bb20f97ec"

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
    Velo is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
    If you set Velo as your default image/video viewer, restore macOS defaults before uninstalling so Finder file associations do not point to a removed app.
  EOS
end
