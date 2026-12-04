cask "asyncgame" do
  version "0.4.0"
  sha256 "643e407c11562521bd50d5cf6e2e598512b3975ff1700818e7c229049e1f2f92"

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
