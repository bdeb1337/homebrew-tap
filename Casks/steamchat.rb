cask "steamchat" do
  version "0.3.1"
  sha256 "7cd1b99699f87918fd49a22ae544ad0f4f63c79df1b11879ab0fb5952fe83d5d"

  url "https://github.com/bdeb1337/steamchat/releases/download/v#{version}/steamchat-v#{version}-macos-universal.zip"
  name "steamchat"
  desc "Tray app for Steam Chat"
  homepage "https://github.com/bdeb1337/steamchat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "steamchat.app"

  uninstall quit: "com.bdeb1337.steamchat"

  zap launchctl: "com.bdeb1337.steamchat",
      trash:     [
        "~/.config/steamchat",
        "~/Library/Application Support/steamchat",
        "~/Library/Caches/com.bdeb1337.steamchat",
        "~/Library/HTTPStorages/com.bdeb1337.steamchat.binarycookies",
        "~/Library/LaunchAgents/com.bdeb1337.steamchat.plist",
        "~/Library/Preferences/com.bdeb1337.steamchat.plist",
        "~/Library/WebKit/com.bdeb1337.steamchat",
      ]
end
