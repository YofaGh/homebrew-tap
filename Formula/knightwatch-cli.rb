class KnightwatchCli < Formula
  desc "Command-line interface for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.1/kwctl-aarch64-apple-darwin.tar.gz"
      sha256 "f70657b8693d0537fe06cff5ab271a7c1d3700d32b28db653ac92cafbe3261ed"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.1/kwctl-x86_64-apple-darwin.tar.gz"
      sha256 "6e2e3e16fd7817a0c0bc8c850ebbc3a04a821f0e57b6866f9f7e02d7687c572c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.1/kwctl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7eb21cb70df00147ba2bc32bb4d97cffef97a5af17b2b16df48d691d562539c"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/1.0.1/kwctl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b00099b57c7d0e6129681bb5ff72127a047b336f756207193aa47c54898aed5"
    end
  end

  def install
    bin.install "kwctl"
  end

  test do
    system "#{bin}/kwctl", "--version"
  end
end
