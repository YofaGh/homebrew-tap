class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.2.0/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "e05c6f74bcd9985e294b0c42a54955758db569a5985fda4698b7c195ffe274bb"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.2.0/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "6fefa44468e2eb64e0db4a031f4ae9f2088a601c559df3aab8646f30f5bcac99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.2.0/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d21adadaca48d06460d902c956b2ec89d7eb09136d88069bf317ba55c965a0a"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.2.0/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "998646c29b6922a6a3db9a7a26fb0aec5e84ca667249d8dba0534ff60a5711a5"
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
