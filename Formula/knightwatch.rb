class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.1.0/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "4c18bd1f806a3f8f28a6c9a4c91b0bdfd3f28929792698345d223c6bbc8f40ba"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.1.0/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "9afb910190ad34be52785661ca1a2749b5d8eb6068d77a9c6eabb3eb4aafc2f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.1.0/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66a010c4da209acb1343be4fbb049b578ec00819f38f9a92befe923d5435fc41"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.1.0/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f01456901b649100e6e726af4a67576b275566ad12721b4fb2190eab334096b3"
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
