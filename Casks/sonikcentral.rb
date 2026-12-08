cask "sonikcentral" do
  version "3.2.2"
  sha256 "0a8be0167d734ab1e4c7529fe59607fc696cf34c4c0b8f73ae048e8d551526ad"

  url "https://downloads.sonikstation.com/production/sonikcentral/v#{version}/SonikCentral-v#{version}.dmg"
  name "SonikCentral"
  desc "Installer, updater and license manager for SonikStation apps and plugins"
  homepage "https://sonikstation.com/get-started"

  # The download page's button asks this API for a short-lived link to the DMG.
  livecheck do
    url "https://api.sonikstation.com/api/v1/downloads/public/sonikcentral?platform=macos"
    strategy :json do |json|
      json["version"]&.delete_prefix("v")
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SonikCentral.app"

  uninstall quit: "com.sonikstation.sonikcentral"

  # SonikCentral is a Qt app with organization name SonikStation and application
  # name SonikCentral, so Qt keeps its data in these places. SonikSearch shares
  # the SonikStation folders. Products installed through SonikCentral, and the
  # downloads and products in ~/Documents/SonikStation, stay.
  zap trash: [
        "~/Library/Application Support/SonikStation/SonikCentral",
        "~/Library/Caches/SonikStation/SonikCentral",
        "~/Library/Preferences/com.sonikstation.SonikCentral.plist",
        "~/Library/Saved Application State/com.sonikstation.sonikcentral.savedState",
      ],
      rmdir: [
        "~/Library/Application Support/SonikStation",
        "~/Library/Caches/SonikStation",
      ]
end
