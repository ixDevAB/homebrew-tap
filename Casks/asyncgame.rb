cask "asyncgame" do
  version "0.42.2"
  sha256 "ee8f3934568cab2d77adad6d976c774dd130b3356a33ac183dad64ca2d9f5836"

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
