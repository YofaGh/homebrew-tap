class KnightwatchCli < Formula
  desc "Command-line interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.3/kwctl-aarch64-apple-darwin.tar.gz"
      sha256 "e801052dcecf7d7fac3e1ab0b6192b93e6321cbe48dff02edefbe0ef34b53648"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.3/kwctl-x86_64-apple-darwin.tar.gz"
      sha256 "a140fb5191a39526ed89e0765a90c68d3f81eabbdfc74acb63aee6c8dd9082fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.3/kwctl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34ea706e4a68599d42a2888cc945217b7dfeb116ee86613add82dfc2e10ff3b3"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.3/kwctl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a107c90034b93a656abd92e55c7c38f3b64bb56fb42a505e208bddc2f4bf6d0"
    end
  end

  def install
    bin.install "kwctl"
  end

  test do
    system "#{bin}/kwctl", "--version"
  end
end
