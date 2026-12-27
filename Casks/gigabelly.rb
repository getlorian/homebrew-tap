cask "gigabelly" do
  version "0.13.4"
  sha256 "40edb6689f9d83694142a2646df0c5cf01917a5af3ae23854738807a599afa14"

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
