class KnightwatchTui < Formula
  desc "Terminal user interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.0/kwtui-aarch64-apple-darwin.tar.gz"
      sha256 "43cae913c797388dda48f5531181848bf46e3a762276f085748c306d26250378"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.0/kwtui-x86_64-apple-darwin.tar.gz"
      sha256 "4feb58d70a93f753c9290424ac058375aab339d6ac26365fabf73412df5905b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.0/kwtui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "691de13321cb5c1d9b736a53e355ac8f1c53c046cee7deb47c015560bbab8bb5"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-tui/1.0.0/kwtui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb148cbfb130350880fbbe4e0f2eda17bf0153852397d08f4b0d6c5624d938a0"
    end
  end

  def install
    bin.install "kwtui"
  end

  test do
    system "#{bin}/kwtui", "--version"
  end
end
