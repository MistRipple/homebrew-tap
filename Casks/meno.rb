cask "meno" do
  version "0.1.4"
  sha256 "4b1227017ebde4cec0cba2e13a0f2e63cdda8f78ad9a404ed8b87c979f4c02ab"

  url "https://github.com/MistRipple/meno-releases/releases/download/v#{version}/Meno-v#{version}-arm64.zip"
  name "Meno"
  desc "Native macOS Finder right-click New File menu in pure Rust"
  homepage "https://github.com/MistRipple/meno-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Meno.app"

  zap trash: [
    "~/Library/Preferences/dev.meno.app.plist",
    "~/Library/Application Support/Meno",
  ]

  caveats <<~EOS
    Meno is currently ad-hoc signed (not Apple-notarized).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Meno.app

    Launch Meno once and enable the Finder Sync extension (or tick "Meno 新建文件"
    in System Settings -> Login Items & Extensions -> Finder Extensions).
  EOS
end
