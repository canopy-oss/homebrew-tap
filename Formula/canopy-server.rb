class CanopyServer < Formula
  desc "Canopy server with embedded web UI and bundled first-party plugins"
  homepage "https://github.com/canopy-oss/canopy"
  license "MIT"
  version "0.1.1"

  depends_on "canopy-oss/tap/canopy"

  on_macos do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-server-#{version}-darwin-arm64.tar.gz"
      sha256 "5d7ccaa9773daa19e8388708576c7c059eb482c50957b879e4521ed49811384d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-server-#{version}-linux-arm64.tar.gz"
      sha256 "f13a0cf1696e982cf8139fca7f8902f73eb1f72ced933cba019f566d83e02075"
    end

    on_intel do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-server-#{version}-linux-x86_64.tar.gz"
      sha256 "e9552cd553e48d383152f13e0d141fd7d3ffbd7ff986459d40b933bb4b12a5f6"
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
