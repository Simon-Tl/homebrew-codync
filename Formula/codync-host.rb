# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.60.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "cd2a7912054ede7d7a5bc9ccf416b824b634c953f0c5e53078d32b0628e76254"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "949e87bc0232d6ed5a995a6aafe84f8910210acee9ce57c97edeb13b872016fe"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "eb21162eb5d414eff03a0197e362a5cac21d8bd407c2c0fbdf3f27a3583df689"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "f2527ad0ef9351de21cd5f69e140cb78222bdf407e451905cff3249c0cb2404c"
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
