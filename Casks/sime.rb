cask "sime" do
  version "0.1.0"
  sha256 "582d570c60e59a98081d3eb86656ba00105c40d504010e351c390bed8d1dc235"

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
