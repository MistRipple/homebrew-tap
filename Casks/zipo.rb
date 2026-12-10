cask "zipo" do
  version "0.1.0"
  sha256 "dc64a6b7d6938941a34381ef9de8d04f815d36bc68e68ac0831a5e3d8f937488"

  url "https://github.com/MistRipple/zipo-releases/releases/download/v#{version}/Zipo-v#{version}-arm64.zip"
  name "Zipo"
  desc "Native macOS archive previewer, smart extractor & AES-256 compressor in pure Rust"
  homepage "https://github.com/MistRipple/zipo-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Zipo.app"

  zap trash: [
    "~/Library/Application Support/Zipo",
    "~/Library/Caches/dev.zipo.app",
    "~/Library/Preferences/dev.zipo.app.plist",
  ]

  caveats <<~EOS
    Zipo is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Zipo.app && open -a Zipo
  EOS
end
