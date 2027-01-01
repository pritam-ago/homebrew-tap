# Written by unbotch's release workflow (ci/homebrew-formula.sh). Edits here are overwritten.
class Unbotch < Formula
  desc "Runs your project; when it fails, finds why, checks your machine, fixes the setup"
  homepage "https://unbotch.dev/"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.1/unbotch-v0.11.1-darwin-arm64.tar.gz"
      sha256 "a0299b763560cddd8acfaee5bb3fd1ad04d048a2fe6ac410dd00b03b86f183e4"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.1/unbotch-v0.11.1-darwin-amd64.tar.gz"
      sha256 "271e754a8be8a2c7cb3b681678e11ddbce043d30194f810e2de38fa76454238a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.1/unbotch-v0.11.1-linux-arm64.tar.gz"
      sha256 "a5dd7672eacb91b52d302d52e6918a23da82bd4c183f4fd0868c6a7818254869"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.1/unbotch-v0.11.1-linux-amd64.tar.gz"
      sha256 "12d5f764cc2bbd681f295e7751064b9d43b9ba2034cb86d23ba8009f55c71359"
    end
  end

  def install
    bin.install "unbotch"
  end

  test do
    assert_match "unbotch #{version}", shell_output("#{bin}/unbotch -v")
  end
end
