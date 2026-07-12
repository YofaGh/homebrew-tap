class KnightwatchCli < Formula
  desc "Command-line interface for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.2/kwctl-aarch64-apple-darwin.tar.gz"
      sha256 "38309c172d001da37ad1c5d059d55b07634aff1d1204514c30466fc63c354efb"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.2/kwctl-x86_64-apple-darwin.tar.gz"
      sha256 "8a101397d353dc0c50c807bc18e6463d9b76e78b4501cca8529f836ab3053b94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.2/kwctl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce790e44bc81f93e8c776b2c41406eaf66e4e0ddd063fe589a1c09a9208ef311"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.2/kwctl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d20256d7a5cdf2d47756e29adee09babf81a2d583ee3e615936c3aa4a696994b"
    end
  end

  def install
    bin.install "kwctl"
  end

  test do
    system "#{bin}/kwctl", "--version"
  end
end
