# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.57.2"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "1f8e2a716774a2ee5e8385444c16c6d0590676df4ec8fe67ebc00afe3c4b3b47"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "2919d09f9895310d6d276eae67e709112a17d48c6b31bc814ecf4841aceab857"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "4ffddf11a331d0ed9406e8c80a24b122cdbcde8a358ab016cb223c94ded9303e"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "ae8f3eb1d4553d5ac0c44931a331136b3c667e81ded613e98c67f600de984dd5"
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
