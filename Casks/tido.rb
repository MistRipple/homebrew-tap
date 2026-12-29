cask "tido" do
  version "1.1.1"
  sha256 "724d1e6fd32eaf989eaff25272b544f27543a4288f938e703a3ae0949d83afa4"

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
