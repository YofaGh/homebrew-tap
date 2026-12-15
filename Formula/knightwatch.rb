class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.0.0/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "cdd05f92ee7acb7d45149b0ee741a2ff14f32adcb8b1e9d025a335459fb083d8"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.0.0/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "7d5f1c79e672e93559a13aba20ccd12d1f673922567a53b7b654a7fb244c7488"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.0.0/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "310bc636cc0f2c081440c19d4f1dd2df292fc305192b63dca98a6698efd7726f"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.0.0/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35fb5d1a94e4673b42dcffcb6bcdb053f306a913ede1a39302b8e56c2baa6e95"
    end
  end

  def install
    bin.install "knightwatch"
    bin.install "kw-systemd-helper" if OS.linux? && File.exist?("kw-systemd-helper")
  end

  test do
    system "#{bin}/knightwatch", "--version"
  end
end
