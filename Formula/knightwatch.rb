class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.20/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "39e7b0a5da31e098b52a830cd6ccb6a40d87afd5ab43a8982d7482f22a1ee8df"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.20/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "bb7d511d8781c2a11eedf35457804bae5a894185ea06e2c75fa30c6523b22d73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.20/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be70c7de22fbc9689dcc8b386a59d318849514284e0388bfec6b10a5f613ba6c"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.20/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c54a2e210ef3bda15dd45217921f1d6b085642597d538818d69a1ef3ce6861d"
    end
  end

  def install
    bin.install "knightwatch"
  end

  test do
    system "#{bin}/knightwatch", "--version"
  end
end
