# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.58.3"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "88d6d9ed1acd8f965b2973c5592903aab26a2563ea40daf11330d62048248a7f"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "4c5a355956d96c1769e6f95e0d993844e70da516fa56b2da5d7cfd4174a943db"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "a4eaedd25aa7dcfbba9345bd420f9cc5910c700cd6a8360db545c7a95a26f9e8"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "68a1ca86ad6a68e91c2eb05934266446dd2a666e6389c073fecadcafbe7a0122"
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
