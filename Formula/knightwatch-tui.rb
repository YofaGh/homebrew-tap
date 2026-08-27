class KnightwatchTui < Formula
  desc "Terminal user interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.1/kwtui-aarch64-apple-darwin.tar.gz"
      sha256 "6c34730909a8dede3813c4cf3df5df06ca3f33d606e5525ec2440dd1b67fd434"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.1/kwtui-x86_64-apple-darwin.tar.gz"
      sha256 "3b7467842ec29eb20ef57f9f20c59f903b66f526104569a7ed9c91aa9c0d7440"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.1/kwtui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc30a56eb40034dcd13b02b549485bd4e0d6bfda037caa3238c17a371ac9f0a0"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.1/kwtui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e32807fb8963a68699f9df2ea26038b5a8c02956de071dd395a589c532783492"
    end
  end

  def install
    bin.install "kwtui"
    bin.install "kw-systemd-helper" if OS.linux? && File.exist?("kw-systemd-helper")
  end

  test do
    system "#{bin}/kwtui", "--version"
  end
end
