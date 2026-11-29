cask "saferm" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "2530b3d8c470f590d34e2511b7b3abc913255d5c6fb1368fa21ef7ca14727c91",
         intel: "8cd0b5bc94d71dc111b9158c6f534a18e25b0affc2611562608c8ae0b4242800"

  url "https://github.com/shdeen/saferm/releases/download/v#{version}/saferm_#{version}_darwin_#{arch}.dmg"
  name "SafeRM"
  desc "Safer alternative to rm and mv for AI coding agents"
  homepage "https://github.com/shdeen/saferm"

  depends_on macos: :ventura

  app "SafeRM.app"
  binary "#{appdir}/SafeRM.app/Contents/MacOS/saferm"

  uninstall quit: [
    "com.shdeen.saferm",
    "com.shdeen.saferm.notify",
  ]
end
