cask "termgram@pre" do
  arch arm: "macos", intel: "macos-x86_64"

  version "0.1.54"
  sha256 arm:   "29ade426133c16fe7c7e9a5a1e14a96ae2cb73dbc5ba89ce060e0f05e427eff4",
         intel: "9f4c63122a74aeca7560c9738f479f29b31ff71dc20c31ad5a71c6a5a6adc379"

  url "https://github.com/iebb/termgram/releases/download/v#{version}/termgram-#{version}-#{arch}.tar.gz"
  name "Termgram"
  desc "Focused, keyboard-first Telegram client for the terminal (prerelease)"
  homepage "https://github.com/iebb/termgram"

  binary "tg"

  caveats <<~EOS
    termgram@pre installs the same tg executable as the termgram and
    termgram-pre formulae; unlink those before linking this cask.
  EOS
end
