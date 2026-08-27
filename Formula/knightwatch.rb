class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.23/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "8df51ae28983843cae18720418d252b98a0f0b6d162dcb409aa66a2b4ed37703"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.23/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "61742f1185e6a5417c515ce64db7daba97917c8fc814dd3a64431a826c890258"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.23/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc2ef879a94e352676e07481978d4b7702ef38df42c30b6dc92dc216e9ce0057"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.23/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d801b09bd0793edec652f0082b75c32a9ce18d14cd37f671784afcfa31dce541"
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
