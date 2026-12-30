class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.6.0/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "c74cc7efd66340da90da11926b359ebde8558ccc7964a995f522a41d8fd8d7b0"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.6.0/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "e2e2f5fbb8cd1cff0a663dabe5dbf71d947a56282dbdf64822be3fb1550939ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.6.0/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6533a8b2265e03b47fcb7ef33abc85e45b3b1862adb0e53fae109f45e1eecd3a"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.6.0/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "360d57dd7afd4afd7fa5e4b2e1a4816b52bf3e143260fefaf3ecd1260a9b8507"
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
