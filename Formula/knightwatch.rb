class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.25/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "412f156dcaeb51592ad739f203f4aa5476ef98b933664063e9907c6c5cdf36b9"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.25/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "543ef4824a12d62fdccbcb0a869cf28bfaac186990384808dadca043f39faced"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.25/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcfb698b531fb42201c273cfc3a5bba42bc6b7b03500d2afbc7ea3df4f5d8752"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.25/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28b4936eeaee05ac876cd76c9013224f44a8927a561e01dc9013186ddc45d1ae"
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
