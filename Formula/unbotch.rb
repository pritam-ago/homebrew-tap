# Written by unbotch's release workflow (ci/homebrew-formula.sh). Edits here are overwritten.
class Unbotch < Formula
  desc "Runs your project; when it fails, finds why, checks your machine, fixes the setup"
  homepage "https://pritam-ago.github.io/unbotch/"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.6.0/unbotch-v0.6.0-darwin-arm64.tar.gz"
      sha256 "7b746e5a8aca8935ce1f3a6183ca98d86e45f73bd8b793d315f529fc1902f2d4"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.6.0/unbotch-v0.6.0-darwin-amd64.tar.gz"
      sha256 "9cd6de66cf1036210c149322a1a791ec97d50cc4ccf8022ff72e9baba4f7cdf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.6.0/unbotch-v0.6.0-linux-arm64.tar.gz"
      sha256 "d69b55831a51ee6c42b0937b5cf7db2204123798284444efe2abb4aa7ff23b7b"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.6.0/unbotch-v0.6.0-linux-amd64.tar.gz"
      sha256 "04c62afccde3e7d891082127d6f4e010fdeb465bfcd87497fb2b6c855940eb27"
    end
  end

  def install
    bin.install "unbotch"
  end

  test do
    assert_match "unbotch #{version}", shell_output("#{bin}/unbotch -v")
  end
end
