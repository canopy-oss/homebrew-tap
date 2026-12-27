class CanopyServer < Formula
  desc "Canopy server with embedded web UI and bundled first-party plugins"
  homepage "https://github.com/canopy-oss/canopy"
  license "MIT"
  version "0.1.0"

  depends_on "canopy-oss/tap/canopy"

  on_macos do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-server-#{version}-darwin-arm64.tar.gz"
      sha256 "aee9143e5749796c25f3b8563d9c8f66cf5c0e9c08be8f5fa64b636462fa1a9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-server-#{version}-linux-arm64.tar.gz"
      sha256 "7944b64f9fe66c349543acd5563dec3458056fdeda185635909655c5aedc0b62"
    end

    on_intel do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-server-#{version}-linux-x86_64.tar.gz"
      sha256 "ddc4bb44862c475a1a80e662b536406366e50e9f9d7f2051413a1a0d1ff14db8"
    end
  end

  def install
    bin.install "bin/canopy-server"
    (share/"canopy/plugins").install Dir["share/canopy/plugins/*.tgz"]
  end

  service do
    run [opt_bin/"canopy-server"]
    keep_alive true
    log_path var/"log/canopy-server.log"
    error_log_path var/"log/canopy-server.log"
  end

  def caveats
    <<~EOS
      Start Canopy in the background:
        brew services start canopy-oss/tap/canopy-server

      Or run in the foreground:
        canopy-server

      Complete first-time passkey setup (or register another passkey later):
        canopy-server tenant setup --open

      Shipped plugins: #{opt_share}/canopy/plugins
    EOS
  end

  test do
    assert_predicate bin/"canopy-server", :executable?
    assert_predicate share/"canopy/plugins", :exist?
    assert_operator Dir[share/"canopy/plugins/*.tgz"].length, :>=, 4
  end
end
