cask "gigabelly" do
  version "0.13.2"
  sha256 "b2c69c713d5a46511130077aca215c0703e79331432a2c3574c863eb7cb8d337"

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
