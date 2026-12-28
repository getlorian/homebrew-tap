cask "gigabelly" do
  version "0.14.1"
  sha256 "2810c1e1eb52b9e303d67dc1d5fa99648e78ef3ece87d4eed7d661fab343ecaa"

  url "https://github.com/getlorian/gigabelly/releases/download/v#{version}/GigaBelly_#{version}_universal.dmg"
  name "GigaBelly"
  desc "Disk analyzer and cleanup tool"
  homepage "https://github.com/getlorian/gigabelly"

  auto_updates true
  depends_on macos: :monterey

  app "GigaBelly.app"

  zap trash: [
    "~/Library/Application Support/app.gigabelly.desktop",
    "~/Library/Caches/app.gigabelly.desktop",
    "~/Library/WebKit/app.gigabelly.desktop",
  ]
end
