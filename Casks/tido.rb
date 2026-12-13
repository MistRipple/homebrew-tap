cask "tido" do
  version "1.0.1"
  sha256 "6b06298330f724cc3b0f6b9ca1c64af64199284990aba92868b69dcbbdf14207"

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
    Tido is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Tido.app
  EOS
end
