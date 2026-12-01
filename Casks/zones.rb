cask "zones" do
  version "1.3,4"
  sha256 "a6f6c3c31c4e206d1ad6134ccd87baaf2a964a2d4bde0ddc2af98220c3a18c1e"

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
