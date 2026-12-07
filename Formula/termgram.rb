class Termgram < Formula
  desc "Focused, keyboard-first Telegram client for the terminal"
  homepage "https://github.com/iebb/termgram"
  version "0.1.52"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iebb/termgram/releases/download/v0.1.52/termgram-0.1.52-macos.tar.gz"
      sha256 "1adf1188d652b934154b51e93addb452ddfab6e6ffd7ec281a0b816cfa984905"
    end
    on_intel do
      url "https://github.com/iebb/termgram/releases/download/v0.1.52/termgram-0.1.52-macos-x86_64.tar.gz"
      sha256 "3443958e812578182466b607eeb82d9f37319292145a25809dabacdd44f71404"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iebb/termgram/releases/download/v0.1.52/termgram-0.1.52-linux-aarch64.tar.gz"
      sha256 "3ad7f3bf54c50cb63283da40d19964ecfbb8543ec8936cbe4daa66113eaf7f48"
    end
    on_intel do
      url "https://github.com/iebb/termgram/releases/download/v0.1.52/termgram-0.1.52-linux.tar.gz"
      sha256 "e31a2de1490e9ecf2d9be55eb160877742d6b66724ccc4b1e7f5c49dad6eef83"
    end
  end

  def install
    bin.install "tg"
  end

  def caveats
    <<~EOS
      Run `tg` to launch Termgram.
      Update this installation with `brew upgrade termgram` instead of `tg update`
      so Homebrew can track the installed version.
    EOS
  end

  test do
    assert_match(/^(?:tg|version)\s+#{Regexp.escape(version.to_s)}$/, shell_output("#{bin}/tg --version"))
    assert_match "Open the TUI", shell_output("#{bin}/tg --help")
    assert_match "unknown argument", shell_output("#{bin}/tg invalid-command 2>&1", 1)
  end
end
