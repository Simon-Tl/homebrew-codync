# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.53.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "2b5a457f5fef8258678b7ce79f168c2757060ebd5ae4e19ac9903f640909b9a2"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "f90a94aa022892da656876aafa037811223fa9264de274f92c44b3448d33bd0a"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "74aae219a0060c85d52cc25f6f4b43059a8c2a779a6fbb570481dd5ac30ade4c"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "024b7c461476bd3818f2308ad6ba00d0554b115c9dc38bbc66ba855856ee3aad"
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
