# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.52.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "08e25f1875e060a2dc7a0d7b847d625d33d633a954b847bd90015d8032c6048c"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "78197a1a52dabf1b5beea5c80debc6f52acf17cb09b24bdc23adfef08eb2c7e2"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "db178a7b9a1d96ae988f55ad5a9ceabc47167c39f61bad1b7e04fced152055b3"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "7545c774bfcc73591c1ade1f1dca4a3fc5f2ce90468d7186442f092b18c384b3"
    end
  end

  def install
    bin.install "codync-host"
    # Linux: the Remote screen helper (needs the system's GStreamer and xdg-desktop-portal).
    bin.install "codync-screen" if OS.linux?
    # Linux: the computer-use driver bots act through (MIT, cua-driver.LICENSE).
    bin.install "cua-driver" if OS.linux?
  end

  def caveats
    <<~EOS
      Start the host in the background and pair your phone:
        codync-host install
        codync-host pair
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codync-host --version")
  end
end
