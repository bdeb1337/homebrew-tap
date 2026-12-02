cask "steamchat" do
  version "0.3.0"
  sha256 "42fdff6fff9ffa33a47ce4ce7b3ae05ec28c3664e1a77056003cad766d618df5"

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
