cask "asyncgame" do
  version "0.50.0"
  sha256 "b16d7b03f7c13a0b293b7dc4f3bf70ea7102e913976acdabe686c3971d4dcb37"

  url "https://updates.async.game/async.game-#{version}-macos.zip"
  name "async.game"
  desc "Board and card games with friends or new opponents, one turn at a time"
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
