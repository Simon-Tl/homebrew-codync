# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.54.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "d02c5e991cc7395347b43d7f9f902e1ecb12bcd883cb68079ba248cc96e157f5"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "65eba4b546b8a4239a30dfc4acaeba1f2710e41a80cd77e09e14ee9110d16bed"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "7e0c83093cc8ee5b747eed84ddb8d7dbbe443382c3b377da860cbec372e493ea"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "7a059979362d268f893fbb37e377125a9e6381cb0e4b6f1c1abd25e6a9007dd0"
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
