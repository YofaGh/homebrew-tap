class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.4.0/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "b2fdf5b1f292c89e838067104c70af095c4769eb58d99724a81f0d50585548b8"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.4.0/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "fac794f9b4ea90b90361a7aa1bdc997ffbe8bf1000bec28cf59c3d9bb67f7450"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.4.0/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b6884675091eaebbcc89f35472ba5f2ee1656398ff46a364869e4d3cffa444a"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.4.0/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa514179b2b155e94de76946c530d2a725a16cbb9f6f4ca8b777fdb460e85bf4"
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
