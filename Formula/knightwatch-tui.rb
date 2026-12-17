class KnightwatchTui < Formula
  desc "Terminal user interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.1.0/kwtui-aarch64-apple-darwin.tar.gz"
      sha256 "df86d938c337fd7d0327ce6937902cec739b37d58c6b2137aad7514ddb007d07"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.1.0/kwtui-x86_64-apple-darwin.tar.gz"
      sha256 "b8507be1194b0bef827f01e00e058e241eb9ff56bec45e22123cc676ba2ded3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.1.0/kwtui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c93fd02ac99c80fcf18d7be7c9cc738da2ebe7ff46e6f77af23a645cd19c6558"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.1.0/kwtui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18daf7c66a62754280c6cb347d0d5c894d5b0318117ac1c27f70877fff9a8817"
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
