cask "shot" do
  version "1.2,3"
  sha256 "4a6a53e735e6e8e84fd6b430d9d7a7ff876302d0f99f6b9c7000c39a5c7c8131"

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
