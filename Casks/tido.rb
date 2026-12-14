cask "tido" do
  version "1.0.3"
  sha256 "a1b36dc5abcd2a156784496cfac7b364e5de3437e4ea2bb5cea6591bf86defa2"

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
