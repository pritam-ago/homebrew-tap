# Written by unbotch's release workflow (ci/homebrew-formula.sh). Edits here are overwritten.
class Unbotch < Formula
  desc "Runs your project; when it fails, finds why, checks your machine, fixes the setup"
  homepage "https://pritam-ago.github.io/unbotch/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.7.0/unbotch-v0.7.0-darwin-arm64.tar.gz"
      sha256 "266d32d9b7ab725a69a603c4d9de15f21d8b04bcd8f1c6b8b2efa03e400fe4b3"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.7.0/unbotch-v0.7.0-darwin-amd64.tar.gz"
      sha256 "95168fb4266cdbb782f58cbe4c1cc0978921bbdb7b13ae3d2a9edf87b7fddcf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.7.0/unbotch-v0.7.0-linux-arm64.tar.gz"
      sha256 "0d5d70f692fa4ed7299c65f7f992c7d6e4795a478ee333a641dd44abc2671a7d"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.7.0/unbotch-v0.7.0-linux-amd64.tar.gz"
      sha256 "057013205d213968fb51ecd553777d7d32e2d775cd9dc59306456166cfc45a11"
    end
  end

  def install
    bin.install "unbotch"
  end

  test do
    assert_match "unbotch #{version}", shell_output("#{bin}/unbotch -v")
  end
end
