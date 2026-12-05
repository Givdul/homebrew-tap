cask "shot" do
  version "1.3,4"
  sha256 "52c5b8eab78a3d829ead7c05fd85996fe360eca0b29f4b0a402f4166f740ce43"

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
