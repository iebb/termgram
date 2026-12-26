class TermgramPre < Formula
  desc "Focused, keyboard-first Telegram client for the terminal"
  homepage "https://github.com/iebb/termgram"
  version "0.1.54"
  license "MIT"

  conflicts_with "termgram", because: "both install the tg binary"

  on_macos do
    on_arm do
      url "https://github.com/iebb/termgram/releases/download/v0.1.54/termgram-0.1.54-macos.tar.gz"
      sha256 "29ade426133c16fe7c7e9a5a1e14a96ae2cb73dbc5ba89ce060e0f05e427eff4"
    end
    on_intel do
      url "https://github.com/iebb/termgram/releases/download/v0.1.54/termgram-0.1.54-macos-x86_64.tar.gz"
      sha256 "9f4c63122a74aeca7560c9738f479f29b31ff71dc20c31ad5a71c6a5a6adc379"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iebb/termgram/releases/download/v0.1.54/termgram-0.1.54-linux-aarch64.tar.gz"
      sha256 "9f9844142ea92cc43181934d2d407077ac0ee07e8044514d68b412e544bf6320"
    end
    on_intel do
      url "https://github.com/iebb/termgram/releases/download/v0.1.54/termgram-0.1.54-linux.tar.gz"
      sha256 "b2ba8eb72681f4060350f6d052dff63bb60d52d4e4ec1abce8fe92b9e4f8f42e"
    end
  end

  def install
    bin.install "tg"
  end

  def caveats
    <<~EOS
      termgram-pre tracks the latest published prerelease.
      Run `tg` to launch Termgram.
      Update this installation with `brew upgrade termgram-pre` instead of `tg update`.
    EOS
  end

  test do
    assert_match(/^(?:tg|version)\s+#{Regexp.escape(version.to_s)}$/, shell_output("#{bin}/tg --version"))
    assert_match "Open the TUI", shell_output("#{bin}/tg --help")
    assert_match "unknown argument", shell_output("#{bin}/tg invalid-command 2>&1", 1)
  end
end
