cask "tido" do
  version "1.1.0"
  sha256 "e64776b7b8dc601a78609d93a8d398aea5f55eb8ecc4d1f6954eb1d0a0ef4d4a"

  url "https://github.com/MistRipple/tido-releases/releases/download/v#{version}/Tido-v#{version}-universal.zip"
  name "Tido"
  desc "Native macOS disk analyzer and cleanup utility in Rust"
  homepage "https://github.com/MistRipple/tido-releases"

  depends_on macos: :ventura

  app "Tido.app"

  zap trash: [
    "~/Library/Application Support/Tido",
    "~/Library/Caches/dev.tido.app",
    "~/Library/Preferences/dev.tido.app.plist",
  ]

  caveats <<~EOS
    Tido is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
  EOS
end
