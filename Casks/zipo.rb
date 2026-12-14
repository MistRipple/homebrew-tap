cask "zipo" do
  version "0.1.3"
  sha256 "99c8fba778b68080e5d3f235ab90e687c87e2d8683653db350becb8e1b762ea0"

  url "https://github.com/MistRipple/zipo-releases/releases/download/v#{version}/Zipo-v#{version}-universal.zip"
  name "Zipo"
  desc "Native macOS archive previewer, smart extractor & AES-256 compressor in Rust"
  homepage "https://github.com/MistRipple/zipo-releases"

  depends_on macos: :ventura

  app "Zipo.app"

  zap trash: [
    "~/Library/Application Support/Zipo",
    "~/Library/Caches/dev.zipo.app",
    "~/Library/Preferences/dev.zipo.app.plist",
  ]

  caveats <<~EOS
    Zipo is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
  EOS
end
