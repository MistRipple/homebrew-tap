cask "meno" do
  version "0.1.2"
  sha256 "28a4130647e1cf89a5e328ee681ccb553d72b9987298eaddd6ebc60e73e48abc"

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
