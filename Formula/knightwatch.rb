class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.24/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "2f40eb64b82c16cfdf297c6f2bbcbc486cecb65d840c1c1adfe1c22d93eb2eed"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.24/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "9978436ea4b78f3bbd57fd97611161b497ad4cfd0cd97108c30f1b5393e39cd5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.24/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99a76ca7bc3fbcc5d0a5b5456802742165b3fec5acedd040cfc38e4d65ee0d5f"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.24/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3845463f230c1f3ef7e76e49804d21cd324c245d8ce5f59a6fc976de500a218"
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
