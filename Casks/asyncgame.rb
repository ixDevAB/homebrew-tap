cask "asyncgame" do
  version "0.14.0"
  sha256 "90a9097003d802568c9fa85ba41b3ed1d9f94d7eb013397d19b93051d931ce0b"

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
