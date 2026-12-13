cask "reko" do
  version "0.1.2"
  sha256 "51cf3e02d63ed899f89e6c237b938481e497815e7737fc05235335ba904419e9"

  url "https://github.com/MistRipple/reko-releases/releases/download/v#{version}/Reko-v#{version}-universal.zip"
  name "Reko"
  desc "Native macOS clipboard history manager with offline Vision OCR in Rust"
  homepage "https://github.com/MistRipple/reko-releases"

  depends_on macos: :ventura

  app "Reko.app"

  zap trash: [
    "~/Library/Application Support/Reko",
    "~/Library/LaunchAgents/dev.reko.app.plist",
    "~/Library/Preferences/dev.reko.app.plist",
  ]

  caveats <<~EOS
    Reko is currently not Apple-notarized (signed with MistRipple self-signed certificate).
    After installing or upgrading, clear macOS quarantine before first launch:
      xattr -dr com.apple.quarantine /Applications/Reko.app
  EOS
end
