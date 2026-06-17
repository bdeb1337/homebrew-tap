cask "steamchat" do
  version "0.2.2"
  sha256 "ed49d24474d196217b0f93ca77426a141c2b813578b56626ec206236e431ca65"

  url "https://github.com/bdeb1337/steamchat/releases/download/v#{version}/steamchat-#{version}-universal.dmg"
  name "steamchat"
  desc "Electron-based web wrapper for Steam Chat"
  homepage "https://github.com/bdeb1337/steamchat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "steamchat.app"

  zap trash: "~/Library/Application Support/steamchat"
end
