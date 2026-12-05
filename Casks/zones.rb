cask "zones" do
  version "1.4,5"
  sha256 "ec5cf652d74120bfc6cfe51a65c219dffea52fdea19685e4aaceaa410deee1b2"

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
