class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.21/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "f8aa9e07f667c95e474cb2a2e165c55275000f07e5c9ebcd0a4c10d7bdbd9f23"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.21/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "c3e55587cd405ba9a95c706434e55124fa2893dd5c33f2248a3ca86a0d7ec057"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.21/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5b99046bf819ccf860dab98b53cee6dedda3bcde6d3c2d340d72c44d143f98a"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.21/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92a5ead5826b93dcb8f5edab16a148fcc5b9c3b30ceeb8ee8ac6f14da62248f4"
    end
  end

  def install
    bin.install "knightwatch"
  end

  test do
    system "#{bin}/knightwatch", "--version"
  end
end
