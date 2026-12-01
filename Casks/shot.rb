cask "shot" do
  version "1.1,2"
  sha256 "5f0ef21d143d8fe70822d21cfbd1b5a897636e1fa64b45b2620eb8a9a6548c06"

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
