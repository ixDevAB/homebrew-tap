cask "asyncgame" do
  version "0.36.0"
  sha256 "36361beb89b6dcd13061d5521468e0f4eb7ecdf37ea8634d71955ae607d957e1"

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
