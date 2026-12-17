class KnightwatchCli < Formula
  desc "Command-line interface client for knightwatch"
  homepage "https://github.com/YofaGh/knightwatch"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.1.0/kwctl-aarch64-apple-darwin.tar.gz"
      sha256 "5caaed9b2bb611326ed8793c5eec59c1dabf7338326653a1836dc409e155b395"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.1.0/kwctl-x86_64-apple-darwin.tar.gz"
      sha256 "27d2e2815dc8206010f3950e3ec592bc64a0c11459076f0ae7775bb947bb9344"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.1.0/kwctl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d585f4f2cbcd70c9f10ff99fdc91ab39aae59660a4cc1850767875802a1401ac"
    end
    on_intel do
      url "https://github.com/YofaGh/knightwatch/releases/download/knightwatch-cli/2.1.0/kwctl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9453f7b88a88f4e71fe1e9cb61ad0f7c537643cf491f4dab2a48ebee3de17d1d"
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
