cask "zipo" do
  version "0.1.1"
  sha256 "d58e176f29656d1843ddc4e6fc0bf33b4aa3879b85142736168efe1e0508c723"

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
    Zipo is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Zipo.app && open -a Zipo
  EOS
end
