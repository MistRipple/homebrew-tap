cask "reko" do
  version "0.1.8"
  sha256 "68639e97d76ad2f260034e6741d38b448cbf4fd45b171d8c956cd444f250c08d"

  url "https://github.com/MistRipple/reko-releases/releases/download/v#{version}/Reko-v#{version}-universal.zip"
  name "Reko"
  desc "Native macOS clipboard history manager with offline Vision OCR in Rust"
  homepage "https://github.com/MistRipple/reko-releases"

  depends_on macos: :ventura

  app "Reko.app"

  zap trash: [
    "~/Library/Application Support/Reko",
    "~/Library/LaunchAgents/dev.reko.app.plist",
    "~/Library/Preferences/dev.reko.app.plist",
  ]

  caveats <<~EOS
    Reko is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
  EOS
end
