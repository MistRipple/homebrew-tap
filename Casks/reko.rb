cask "reko" do
  version "0.1.1"
  sha256 "f6844f21ca5ebac69e6a400511698f17f5c8848292ef0aa8f167db7163d6e9fb"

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
    Reko is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Reko.app
  EOS
end
