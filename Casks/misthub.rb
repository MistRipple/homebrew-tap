cask "misthub" do
  version "0.2.15"
  sha256 "502cfa35bf8152bf298ea40963c83081464156bf406f6eaed60884abcc69f64f"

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
