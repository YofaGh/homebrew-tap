class KnightwatchTui < Formula
  desc "Terminal user interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.2.0/kwtui-aarch64-apple-darwin.tar.gz"
      sha256 "39cc1ef290e2b87923eb74ebb0554077caaee2190f8721c896f0f04a23bf6c70"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.2.0/kwtui-x86_64-apple-darwin.tar.gz"
      sha256 "8f3cbfe1b8f41fe4a3ae19b51c10b9baee5d34c4591130fc7209f27a9e33eddd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.2.0/kwtui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0bdb48ca6d0b63d0444b20c5608d1f99a9c6820e152263f4368772492fcd45e"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/2.2.0/kwtui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3dba64784bccfc473be5d4832a77d112aa1cc58e140fda889f15f82691a3b7a9"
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
