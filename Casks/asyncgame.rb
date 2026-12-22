cask "asyncgame" do
  version "0.40.2"
  sha256 "3f113945fb8d8c60352295c550dafd7095a9bae061e64e4baf97ad14f806d118"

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
