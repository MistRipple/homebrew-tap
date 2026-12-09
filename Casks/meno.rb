cask "meno" do
  version "0.3.0"
  sha256 "6d4f86bef470f8d619419241fd579649dc1e6284c516fb2819860df958806452"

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
    "~/Library/LaunchAgents/dev.meno.app.helper.plist",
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
