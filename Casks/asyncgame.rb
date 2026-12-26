cask "asyncgame" do
  version "0.43.0"
  sha256 "7a1af57a9054a7512c0b92470bef3a327bd906972c757dc9211b2ba29889f9c3"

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
