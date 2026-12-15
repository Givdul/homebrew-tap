cask "zones" do
  version "1.5,6"
  sha256 "8d41ff295f581145df10f89ace15b92a54b544f0b108e59d6a078883b11e4c71"

  url "https://apps.givdul.com/zones/updates/Zones-#{version.csv.first}-#{version.csv.second}.zip"
  name "Zones"
  desc "Window manager with custom zones you drop windows into"
  homepage "https://apps.givdul.com/zones"

  livecheck do
    url "https://apps.givdul.com/zones/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Zones.app"

  zap trash: [
    "~/Library/Caches/com.ludvighansen.zones",
    "~/Library/HTTPStorages/com.ludvighansen.zones",
    "~/Library/Preferences/com.ludvighansen.zones.plist",
    "~/Library/WebKit/com.ludvighansen.zones",
  ]
end
