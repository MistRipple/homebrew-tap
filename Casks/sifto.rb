cask "sifto" do
  version "0.1.1"
  sha256 "02006169ba366ac0748fed6de2253c0a4ed1b23fde8b3192d78316fd75502980"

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
