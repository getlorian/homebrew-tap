cask "gigabelly" do
  version "0.13.1"
  sha256 "0424d2685d43cef1f09f189000f937d799123f3cf11d918f69fe410797e6bae5"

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
