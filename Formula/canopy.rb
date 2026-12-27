class Canopy < Formula
  desc "Canopy CLI, TUI, and plugin developer tools"
  homepage "https://github.com/canopy-oss/canopy"
  license "MIT"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-#{version}-darwin-arm64.tar.gz"
      sha256 "e392766e2e6927302c718c03496c7681d7c76f0aa8535d956a66dbe89985d705"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-#{version}-linux-arm64.tar.gz"
      sha256 "4724eef1913870d77ac5161309841c78e09ebac3e0a5798d603b00d5b114ead2"
    end

    on_intel do
      url "https://github.com/canopy-oss/canopy/releases/download/v#{version}/canopy-#{version}-linux-x86_64.tar.gz"
      sha256 "3d392cc2b78a86007122844969f25688ae58fd4766e6cc00478ac087143a201b"
    end
  end

  def install
    bin.install "bin/canopy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canopy --version")
  end
end
