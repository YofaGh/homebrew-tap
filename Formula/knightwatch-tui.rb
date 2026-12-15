class KnightwatchTui < Formula
  desc "Terminal user interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.0.0/kwtui-aarch64-apple-darwin.tar.gz"
      sha256 "9b673ba19c34e0e332425144cfb9811e01d911a26b2fee39b7c52eb70cf66cc3"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.0.0/kwtui-x86_64-apple-darwin.tar.gz"
      sha256 "e574e52f70f97f9c3f5497df865f77bb87dece3e6dfd4c9209f3887db81d6c12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.0.0/kwtui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e22c330fb331b374399216c1274cf3706b50a355bc23fdd57476855bfab98b0"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.0.0/kwtui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2473a04c0ebf5eb6d5198bd17c85be42d55b1a98619a19b73879ff10f317a88"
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
