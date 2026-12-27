cask "canopy" do
  version "0.1.0"
  sha256 "76115ffd0f30fb7eab7c0a7aef3e7a33b98e56bb4daf546359305ab6685f9536"

  url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/Canopy-#{version}-darwin-arm64.dmg"
  name "Canopy"
  desc "Native macOS workspace client for Canopy"
  homepage "https://github.com/canopy-oss/canopy"

  depends_on macos: ">= :ventura"

  app "Canopy.app"

  zap trash: [
    "~/Library/Application Support/io.github.canopy-oss.app",
    "~/Library/Caches/io.github.canopy-oss.app",
    "~/Library/Preferences/io.github.canopy-oss.app.plist",
  ]
end
