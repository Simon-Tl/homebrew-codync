# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.59.1"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "ed5c39f2d7ba639a6df8f0ae3b5dd994d7291b34d2c0d0dfa4a22b992423d237"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "781565f31622a312813d211c0ddd346f891d68652a52607efcf8791b112edf20"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "9bfaae30b119c56f08b238d581d17551b0ec968abac59d0b1fa586db3be8ccef"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "cf1a6877c38eb92a481f5eaafb1b26e8cadfe403afb24746a1274aee06120f8a"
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
