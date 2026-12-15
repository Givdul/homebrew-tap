cask "shot" do
  version "1.4,5"
  sha256 "08b686370c432ebc944b5d1515c7a6dabf725f85589c8b03b9da9790ef25dc66"

  url "https://apps.givdul.com/shot/updates/Shot-#{version.csv.first}-#{version.csv.second}.zip"
  name "Shot"
  desc "Screenshot tool with Freeze Screen, scrolling capture, and text capture"
  homepage "https://apps.givdul.com/shot"

  livecheck do
    url "https://apps.givdul.com/shot/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Shot.app"

  zap trash: "~/Library/Containers/dev.ludvigh.shot"
end
