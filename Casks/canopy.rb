cask "canopy" do
  version "0.1.1"
  sha256 "807aa398bbd56f7139fb48647c5c5da3266b084eff4d97240f63d72af57af4ae"

  url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/Canopy-#{version}-darwin-arm64.dmg"
  name "Canopy"
  desc "Native macOS workspace client for Canopy"
  homepage "https://github.com/canopy-oss/canopy"

  depends_on macos: :ventura

  app "Canopy.app"

  zap trash: [
    "~/Library/Application Support/io.github.canopy-oss.app",
    "~/Library/Caches/io.github.canopy-oss.app",
    "~/Library/Preferences/io.github.canopy-oss.app.plist",
  ]
end
