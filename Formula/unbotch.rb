# Written by unbotch's release workflow (ci/homebrew-formula.sh). Edits here are overwritten.
class Unbotch < Formula
  desc "Runs your project; when it fails, finds why, checks your machine, fixes the setup"
  homepage "https://pritam-ago.github.io/unbotch/"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.10.0/unbotch-v0.10.0-darwin-arm64.tar.gz"
      sha256 "b7abe67f26276058b97dc14c1c251b3ca8ed0f04c2715a268a65283f7167f536"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.10.0/unbotch-v0.10.0-darwin-amd64.tar.gz"
      sha256 "19647c017c5aba4ab1fe6c0fdca9b1e55df669035dfc983277dea00f375e1f0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.10.0/unbotch-v0.10.0-linux-arm64.tar.gz"
      sha256 "2a60ff31d657984d8511f0cb4dab4165d14cdbfff6836f01e98e940fda51b3ac"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.10.0/unbotch-v0.10.0-linux-amd64.tar.gz"
      sha256 "e432b8daedb74ab23c6be74ccb984b28c3656715e1bc3442e4fa6d42a2a05853"
    end
  end

  def install
    bin.install "unbotch"
  end

  test do
    assert_match "unbotch #{version}", shell_output("#{bin}/unbotch -v")
  end
end
