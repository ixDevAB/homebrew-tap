cask "asyncgame" do
  version "0.34.0"
  sha256 "17137c9b9b314d67f83191b954cb284e76cd5984403fbd8c62052c18409bc427"

  url "https://updates.async.game/async.game-#{version}-macos.zip"
  name "async.game"
  desc "Play board and card games with friends at your own pace"
  homepage "https://async.game/"

  auto_updates true
  depends_on macos: :monterey

  app "async.game.app"

  zap trash: [
    "~/Library/Application Support/async.game",
    "~/Library/Caches/game.async.client",
    "~/Library/HTTPStorages/game.async.client",
    "~/Library/Preferences/game.async.client.plist",
    "~/Library/Saved Application State/game.async.client.savedState",
  ]
end
