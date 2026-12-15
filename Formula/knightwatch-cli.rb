class KnightwatchCli < Formula
  desc "Command-line interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.0.0/kwctl-aarch64-apple-darwin.tar.gz"
      sha256 "00a2feb28d462dfa502f3ed55333d81d4fa2ff0be760d2b38d711e58ce35a030"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.0.0/kwctl-x86_64-apple-darwin.tar.gz"
      sha256 "8d1894b7c7ff2fe3d14aae96615f2ef0bbe7d43ef263ba8cc3cc5efa479181d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.0.0/kwctl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c08c3c433ef4418f56b54254443a6d8bdb3d6c893f2bf17ab1f7d0b19f4f0392"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.0.0/kwctl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b00004b78e272a5be3f37b27226c2c389741231f4aad2f01aec45e1f29c96ce"
    end
  end

  def install
    bin.install "kwctl"
    bin.install "kw-systemd-helper" if OS.linux? && File.exist?("kw-systemd-helper")
  end

  test do
    system "#{bin}/kwctl", "--version"
  end
end
