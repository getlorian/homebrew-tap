cask "gigabelly" do
  version "0.14.0"
  sha256 "266ca89532b6431cfc2989de6df1c9521a53845aef34ecb76ed690a67c2d622e"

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
