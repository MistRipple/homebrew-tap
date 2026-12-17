cask "sifto" do
  version "0.1.0"
  sha256 "fa24b49c80a0b1c95b8c83ef1fb6c4c915ca6b196b6bd29aef7ddcfc202c3aab"

  url "https://github.com/MistRipple/sifto-releases/releases/download/v#{version}/Sifto-v#{version}-universal.zip"
  name "Sifto"
  desc "Native macOS instant file search utility in pure Rust"
  homepage "https://github.com/MistRipple/sifto-releases"

  depends_on macos: :ventura

  app "Sifto.app"

  zap trash: [
    "~/Library/Application Support/Sifto",
    "~/Library/Caches/dev.sifto.app",
    "~/Library/Preferences/dev.sifto.app.plist",
  ]

  caveats <<~EOS
    Sifto is signed by MistRipple and is not notarized by Apple.
    Verify the source before allowing this app in System Settings > Privacy & Security.
  EOS
end
