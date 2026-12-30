cask "misthub" do
  version "0.2.20"
  sha256 "be17d327a14b787bbe635b8c75cf530e9dba016bb1df56492e99bd08f5610943"

  url "https://github.com/MistRipple/misthub-releases/releases/download/v#{version}/MistHub-v#{version}-universal.zip"
  name "MistHub"
  desc "Lightweight pure-Rust macOS native app store for curated Rust utilities"
  homepage "https://github.com/MistRipple/misthub-releases"

  depends_on macos: :ventura

  app "MistHub.app"

  zap trash: [
    "~/Library/Application Support/MistHub",
    "~/Library/Preferences/dev.misthub.app.plist",
    "~/Library/Caches/dev.misthub.app",
  ]
end
