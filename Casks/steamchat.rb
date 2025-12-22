cask "steamchat" do
  version "0.2.1"
  sha256 "ebffa4df10dfcc1ad6b9ac6a9b5ed11d4ef39ae511ed86a3a606f556c43ac7e8"

  url "https://github.com/bdeb1337/steamchat/releases/download/v#{version}/steamchat-#{version}-universal.dmg"
  name "steamchat"
  desc "Electron-based web wrapper for Steam Chat"
  homepage "https://github.com/bdeb1337/steamchat"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "steamchat.app"

  zap trash: "~/Library/Application Support/steamchat"
end
