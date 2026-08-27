class KnightwatchCli < Formula
  desc "Command-line interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.4/kwctl-aarch64-apple-darwin.tar.gz"
      sha256 "2412d4e98f0347466fbb0a9c6438a5bdb6f21cab3afe8a6cd3779fb4c78d38df"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.4/kwctl-x86_64-apple-darwin.tar.gz"
      sha256 "da4c53c2d63d3570842e3b0426837f329e1a9bd3b4d74b8af1cccdbdf49f8d64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.4/kwctl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca121350f94463b61573d42f5d70387a8cf316c1cc745472ca29074197130a28"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.4/kwctl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23895ccc15a7b4f2c234cf6503e833804bac00c118cfbe19c9c2f78699132ac7"
    end
  end

  def install
    bin.install "kwctl"
    bin.install "kw-systemd-helper" if OS.linux? && File.exist?("kw-systemd-helper")
  end

  test do
    system "#{bin}/kwctl", "--version"
  end
end
