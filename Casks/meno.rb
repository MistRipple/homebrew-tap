cask "meno" do
  version "0.2.2"
  sha256 "7162175405b80eea5f4106d8524f4dd829520b060e3a18ecdb7a524e2958e028"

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
