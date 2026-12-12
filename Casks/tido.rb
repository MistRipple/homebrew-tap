cask "tido" do
  version "1.0.0"
  sha256 "9d7d5ec59bfbecb5b8a524bccbec363c8cd602a215f687b6f1037478f373cf4d"

  url "https://github.com/MistRipple/tido-releases/releases/download/v#{version}/Tido-v#{version}-arm64.zip"
  name "Tido"
  desc "Native macOS disk analyzer and cleanup utility in pure Rust"
  homepage "https://github.com/MistRipple/tido-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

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
