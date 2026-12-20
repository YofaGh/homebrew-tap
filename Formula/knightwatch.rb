class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.3.0/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "5c08d159a1f6c38d04abc71306b8a6e2d91be6765c77fc021d62605d9932d5a8"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.3.0/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "87cb8ae515b90820dc3866f03f672903f842de2e39b9c67eb5a35f35dda687f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.3.0/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8c0dc902cc66d68541aeb0356398e41a36f0a1840cd4307264f982858d7e08d"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/2.3.0/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e32c5894f83f3791c010d883a8a16291cbdab2deded9d37947bfae045fa719bd"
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
