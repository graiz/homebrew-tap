# Installs the prebuilt kb from a GitHub release of graiz/kittybrowser.
# update.sh fills in the version and checksums for each release.
class Kittybrowser < Formula
  desc "Fast web browser that runs in a terminal pane, drawn with kitty graphics"
  homepage "https://github.com/graiz/kittybrowser"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/graiz/kittybrowser/releases/download/v0.4.0/kb-aarch64-apple-darwin.tar.gz"
      sha256 "be13ae4aa1423b2c35c9931ba6f538bffd7fa5e5080ffb4d1064fda0db11f9ed"
    end
    on_intel do
      url "https://github.com/graiz/kittybrowser/releases/download/v0.4.0/kb-x86_64-apple-darwin.tar.gz"
      sha256 "c7c3382f018576caa785e3ae04f6c6c457ec662606be29da8e73dac5e94cd2a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/graiz/kittybrowser/releases/download/v0.4.0/kb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01c0d04bc37d547e5378c8225bb0c3b7abbc800a0296c3d7fb0a972ceffcd4f3"
    end
    on_intel do
      url "https://github.com/graiz/kittybrowser/releases/download/v0.4.0/kb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff835032ae1d1f4383036c7df8251b5200525b19c46458298be0abf0aa2c76f3"
    end
  end

  def install
    bin.install "kb"
  end

  def caveats
    <<~EOS
      kb needs Chrome, Chromium, Edge or Brave, and a terminal with the kitty
      graphics protocol (Ghostty, kitty, WezTerm or Rex). Run `kb doctor` to check.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kb --version")
  end
end
