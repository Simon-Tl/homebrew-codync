# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.58.2"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "9028b61eccdd56fc85f05c3b61177c637142852422fb7ee6632e5eb098cad0f8"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "dee8dc8579aab465c7d87c84f20c7c9387f7c07b9bf88aefa81cebc3c7191454"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "7ccecfb3516737ffc7918386b863488b06a55791270c470b125280bcd08e5ae6"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "21a5be83dbba1a76a82111d074fe3a1f2da552e34628adbecd85ada4f28c9bba"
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
