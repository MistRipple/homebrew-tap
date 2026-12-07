cask "misthub" do
  version "0.2.1"
  sha256 "5e3c067144fbf400178bd7f9fcc0c41fcbb90a70b718ca779f0a698decef64ac"

  url "https://github.com/MistRipple/misthub-releases/releases/download/v#{version}/MistHub-v#{version}-arm64.zip"
  name "MistHub"
  desc "Lightweight pure-Rust macOS native app store for curated Rust utilities"
  homepage "https://github.com/MistRipple/misthub-releases"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "MistHub.app"

  zap trash: [
    "~/Library/Application Support/MistHub",
    "~/Library/Preferences/dev.misthub.app.plist",
    "~/Library/Caches/dev.misthub.app",
  ]

  caveats <<~EOS
    MistHub is currently ad-hoc signed (not Apple-notarized).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/MistHub.app
  EOS
end
