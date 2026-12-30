# Written by unbotch's release workflow (ci/homebrew-formula.sh). Edits here are overwritten.
class Unbotch < Formula
  desc "Runs your project; when it fails, finds why, checks your machine, fixes the setup"
  homepage "https://pritam-ago.github.io/unbotch/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.9.0/unbotch-v0.9.0-darwin-arm64.tar.gz"
      sha256 "0192ccf4c945ee6b82fc88f231fd167b434aa7a831d455bc131ff956caf669fe"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.9.0/unbotch-v0.9.0-darwin-amd64.tar.gz"
      sha256 "f8a8d6c08c6fb61c732f43bb829dfe3021ace34daad3c0ae6327446a458fc2fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.9.0/unbotch-v0.9.0-linux-arm64.tar.gz"
      sha256 "ebc87617695a57daac6c0873825a4ef434ef2edfe6354b13b3bb40ace3b94e76"
    end
    on_intel do
      url "https://github.com/pritam-ago/unbotch/releases/download/v0.9.0/unbotch-v0.9.0-linux-amd64.tar.gz"
      sha256 "96cdcbd74cfc15805558c8c3bdf269288d40a992afbe10396bc6533258d07288"
    end
  end

  def install
    bin.install "unbotch"
  end

  test do
    assert_match "unbotch #{version}", shell_output("#{bin}/unbotch -v")
  end
end
