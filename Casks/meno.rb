cask "meno" do
  version "0.3.2"
  sha256 "59b6d8b43ce8c6a655afbb48baa89af57f732ba8d0292897e7f7937aa0bfc235"

  url "https://github.com/MistRipple/meno-releases/releases/download/v#{version}/Meno-v#{version}-universal.zip"
  name "Meno"
  desc "Native macOS Finder right-click New File menu in Rust"
  homepage "https://github.com/MistRipple/meno-releases"

  depends_on macos: :ventura

  app "Meno.app"

  zap trash: [
    "~/Library/Preferences/dev.meno.app.plist",
    "~/Library/Application Support/Meno",
    "~/Library/LaunchAgents/dev.meno.app.helper.plist",
  ]

  caveats <<~EOS
    Meno is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine and launch Meno once
    so macOS registers the updated Finder Sync extension:
      xattr -dr com.apple.quarantine /Applications/Meno.app && open -a Meno

    If the Desktop right-click menu does not refresh immediately after enabling,
    relaunch Finder (Option + right-click Finder in the Dock -> Relaunch).
  EOS
end
