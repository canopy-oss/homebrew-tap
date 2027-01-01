class Canopy < Formula
  desc "Canopy CLI, TUI, and plugin developer tools"
  homepage "https://github.com/canopy-oss/canopy"
  license "MIT"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-#{version}-darwin-arm64.tar.gz"
      sha256 "58a9e00ae2aecae9c29c1deb1324b5df8974126d0fc9453379d85c86d044e8b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-#{version}-linux-arm64.tar.gz"
      sha256 "5641a43c25759e367745f75d680fd378a9605e2f6a353cba6836e2e5c5a6af5c"
    end

    on_intel do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-#{version}-linux-x86_64.tar.gz"
      sha256 "b078636affc0adfd41b359f93f4b51ede5af6f1563f98ca35a4669f06c65d07b"
    end
  end

  def install
    bin.install "bin/canopy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canopy --version")
  end
end
