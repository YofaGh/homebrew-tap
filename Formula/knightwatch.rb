class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.5.0/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "ae10f4e5620bab5afc65966b38f3c0811dd5db05b81c6804f170bfa88fd5ffe7"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.5.0/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "fdb605d7f9409cace074f957a2d2af8ffef04775626be0497a4f9b659467ced5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.5.0/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e83bea3d85c1de20aabba75d810bb2653b17ec6e339d150e1ae34f2c19b0acb"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.5.0/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1959e2c20f8b747ab22bd525fd07371fb3dd0b2b3d6f6dfb6e58db4cffa2b89f"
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
