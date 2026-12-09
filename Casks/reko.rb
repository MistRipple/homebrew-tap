cask "reko" do
  version "0.1.0"
  sha256 "9025817294c036decc621877700e035724745cd64d70a353177feeb16d355533"

  url "https://github.com/MistRipple/reko-releases/releases/download/v#{version}/Reko-v#{version}-arm64.zip"
  name "Reko"
  desc "Native macOS clipboard history manager with offline Vision OCR in pure Rust"
  homepage "https://github.com/MistRipple/reko-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Reko.app"

  zap trash: [
    "~/Library/Application Support/Reko",
    "~/Library/LaunchAgents/dev.reko.app.plist",
    "~/Library/Preferences/dev.reko.app.plist",
  ]

  caveats <<~EOS
    Reko is currently ad-hoc signed (not Apple-notarized).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Reko.app
  EOS
end
