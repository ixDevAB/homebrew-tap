cask "asyncgame" do
  version "0.42.1"
  sha256 "7b2d17909d475b38d599f5b3564cf22c76c055e061c750e50f9ade1a2a2474b2"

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
