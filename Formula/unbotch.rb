# Written by unbotch's release workflow (ci/homebrew-formula.sh). Edits here are overwritten.
class Unbotch < Formula
  desc "Runs your project; when it fails, finds why, checks your machine, fixes the setup"
  homepage "https://pritam-ago.github.io/unbotch/"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.0/unbotch-v0.11.0-darwin-arm64.tar.gz"
      sha256 "709f61b177f7482c2a1cabe4a8b585d258d453d3f2ad612acfb03eacf8f4d7ab"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.0/unbotch-v0.11.0-darwin-amd64.tar.gz"
      sha256 "0224a7751e20cf8c0ee36f5779804cd7855cd312d349442288ec8139ba492693"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.0/unbotch-v0.11.0-linux-arm64.tar.gz"
      sha256 "3bacc243c3d59eb26c4a02eb113f26fb3da9a9a98dc31a9ac01540618208320f"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.11.0/unbotch-v0.11.0-linux-amd64.tar.gz"
      sha256 "4b5003aab39e8e9b4bf1427f46038230ff3b20e6363b34b2ad7dfef506118204"
    end
  end

  def install
    bin.install "unbotch"
  end

  test do
    assert_match "unbotch #{version}", shell_output("#{bin}/unbotch -v")
  end
end
