cask "meno" do
  version "0.1.5"
  sha256 "fe51263061d4c921f4bbea63206e56e8e0738137c98a1b20af844162cb11bf65"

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
    After installing or upgrading, clear macOS quarantine and launch Meno once
    so macOS registers the updated Finder Sync extension:
      xattr -dr com.apple.quarantine /Applications/Meno.app && open -a Meno

    If the Desktop right-click menu does not refresh immediately after enabling,
    relaunch Finder (Option + right-click Finder in the Dock -> Relaunch).
  EOS
end
