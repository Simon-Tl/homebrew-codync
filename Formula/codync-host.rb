# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.56.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "0697a0cc795f2cf5adf8c0b1876fbcdf00a1cb72921f9e886f29446152f2dea5"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "98ed323cf9fefab33f4a4535b8bdfad62d257d253bcd3e96e67003abb30dee1b"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "288918b88c839102d569f21da95d2e535ad50dbbaa86b7e437c9f22499f43afb"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "edd411b3d1ad1de8886ee51b736a31fad8bbd398d99544aa53aa1f52ac190905"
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
