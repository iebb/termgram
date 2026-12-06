class Termgram < Formula
  desc "Focused, keyboard-first Telegram client for the terminal"
  homepage "https://github.com/iebb/termgram"
  version "0.1.50"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iebb/termgram/releases/download/v0.1.50/termgram-0.1.50-macos.tar.gz"
      sha256 "42e6b5c3c45ec7b4ea5c878dcb00f481759b6083d6cabcad9a8352bda3a174ba"
    end
    on_intel do
      url "https://github.com/iebb/termgram/releases/download/v0.1.50/termgram-0.1.50-macos-x86_64.tar.gz"
      sha256 "57e309b5800674e65c7b08a7ef3a9f99cf24a4b396fdf56c7795cdf6fda402b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iebb/termgram/releases/download/v0.1.50/termgram-0.1.50-linux-aarch64.tar.gz"
      sha256 "3b97c6f6071875ac521ce47ff23cd3456e0e331a7b51b6b7ca547285a1c0f1fb"
    end
    on_intel do
      url "https://github.com/iebb/termgram/releases/download/v0.1.50/termgram-0.1.50-linux.tar.gz"
      sha256 "efeae0e66a385e3853d8c0ee6765d49f8ce8fd9b61d002652e9fc2d98f62f78a"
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
