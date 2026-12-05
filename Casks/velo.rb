cask "velo" do
  version "0.1.0"
  sha256 "c982d753fba0804df602304326be0224897f65475047d72efb477903a17e3358"

  url "https://github.com/MistRipple/homebrew-tap/releases/download/velo-v#{version}/Velo-v#{version}-arm64.zip"
  name "Velo"
  desc "Ultra-fast native macOS photo & video viewer in pure Rust"
  homepage "https://github.com/MistRipple/homebrew-tap"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Velo.app"

  zap trash: [
    "~/Library/Preferences/dev.velo.viewer.plist",
  ]
end
