cask "saferm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "941cd99e033085b913da342aa3a21e790c783ee42a527427cf3c09a2bcd7c49e",
         intel: "9075f206da45afae66c706cdb21d6ced58dada73cb3842576e1403c775ee006a"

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
