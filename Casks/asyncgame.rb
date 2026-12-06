cask "asyncgame" do
  version "0.8.1"
  sha256 "ccbf20754b644fbfb4aab7fb49b5d637faeccdd9403b334f55b62ddfa3a100b6"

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
