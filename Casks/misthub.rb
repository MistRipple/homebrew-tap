cask "misthub" do
  version "0.2.11"
  sha256 "96e1ddedb7e66d5f8a3dd7c43507958577c694df2af10afde7c586e69a73f5ee"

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
end
