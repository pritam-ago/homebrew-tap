# Written by unbotch's release workflow (ci/homebrew-formula.sh). Edits here are overwritten.
class Unbotch < Formula
  desc "Runs your project; when it fails, finds why, checks your machine, fixes the setup"
  homepage "https://pritam-ago.github.io/unbotch/"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.8.0/unbotch-v0.8.0-darwin-arm64.tar.gz"
      sha256 "e7d208b4cecf8db537a97d77edcc7ad571721e42f71c94656665d3205931329d"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.8.0/unbotch-v0.8.0-darwin-amd64.tar.gz"
      sha256 "a2f7ad2a4e71d981dbd55c1f907f8515649be8ff2927a1d2466ba47e4e8a1573"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.8.0/unbotch-v0.8.0-linux-arm64.tar.gz"
      sha256 "8f53cbe2c73d016d2e265767176add8a4fdcc786cb91dbabff209bcc672bee56"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.8.0/unbotch-v0.8.0-linux-amd64.tar.gz"
      sha256 "a7f866f918cb0628e38a2b1a21148027a1ee95047adb55dfc0b54c3f7b8a49c0"
    end
  end

  def install
    bin.install "unbotch"
  end

  test do
    assert_match "unbotch #{version}", shell_output("#{bin}/unbotch -v")
  end
end
