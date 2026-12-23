cask "sime" do
  version "0.2.4"
  sha256 "9e97c58c347d2b554c1497c9fcf36e7980797a733f848bded40230c04280158e"

  url "https://github.com/devsunb/sime/releases/download/v#{version}/Sime-#{version}.zip"
  name "Sime"
  desc "Korean input method with automatic Hangul and English switching"
  homepage "https://github.com/devsunb/sime"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  input_method "Sime.app"

  postflight_steps do
    terminate_process "Sime"
  end

  uninstall_preflight_steps do
    terminate_process "Sime"
  end

  zap trash: [
    "~/.config/sime",
    "~/Library/Logs/Sime.log*",
    "~/Library/Preferences/dev.sunb.inputmethod.sime.plist",
  ]

  caveats <<~EOS
    Add Sime in System Settings > Keyboard > Input Sources > Edit (Korean - 선비).
    If it is not listed, log out and log back in.
    Sime asks for accessibility permission when it first starts.
  EOS
end
