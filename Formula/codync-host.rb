# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.55.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "e694df31e3c6c4bf174fb9f09c0048887f6192526b1eb242176cf9bcb9f7f53e"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "32843938fb32d81660371117ea2e728e9a88883b33c2734084288f5c323ffce0"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "6db1d3cce6d31a6d5f7d4f55c9e384724cdce9704893ce95c41df1610e8e1c69"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "bc5e1d30d096d822d8069a30a71b0e2e5b03739c4315b35897ca6d21366a3e97"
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
