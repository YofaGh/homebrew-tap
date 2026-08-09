class Knightwatch < Formula
  desc "System Monitoring tool"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.22/knightwatch-aarch64-apple-darwin.tar.gz"
      sha256 "319b4e5045b819e3ea3af46824cdc21780e3edb484466a74adba4dcee9f8ddaf"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.22/knightwatch-x86_64-apple-darwin.tar.gz"
      sha256 "c68199e3b880c71aacc5f3f54a20c47045f9912db8dc813e0c26e2fc26dbc5d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.22/knightwatch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73dfd30177b1d1ab4c37929b3d86d27112e549f75d766720724e3ec78c5a0636"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch/1.0.22/knightwatch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "977ba7524444bb94fc86a291f6df0d1d5aab2a8798b2392c33d81e39faa759e8"
    end
  end

  def install
    bin.install "knightwatch"
  end

  test do
    system "#{bin}/knightwatch", "--version"
  end
end
