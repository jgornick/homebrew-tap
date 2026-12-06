cask "ujam-app" do
  arch arm: "-arm64"

  version "1.2.13"
  sha256 arm:   "5cdd4d9aeeb4bf9ba5f2993725ced09fb54634fd29efb8f4b00cfa133403e994",
         intel: "5fc1e360160648210f120d9ca682a1a4e5da8564c1f80afb8fbd16fe9ab9d4e3"

  url "https://software.ujam.com/ujamapp/UJAM-#{version}#{arch}.dmg"
  name "UJAM App"
  desc "Installer, updater and license manager for UJAM virtual instruments"
  homepage "https://www.ujam.com/ujam-app/"

  livecheck do
    url "https://software.ujam.com/ujamapp/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "UJAM.app"

  # The app installs this launchd daemon with admin rights the first time it
  # installs a plugin. These paths come from its ProductInstallServiceMac.js.
  # Plugins installed through the app are separate products and stay installed.
  uninstall launchctl: "com.ujam.ujaminstallservice",
            quit:      "com.ujam.ujam",
            delete:    [
              "/Library/LaunchDaemons/com.ujam.installservice.plist",
              "/Library/PrivilegedHelperTools/UJAM Install Service.app",
            ]

  # ~/Library/Application Support/UJAM is left alone: it holds the instruments'
  # own user presets.
  zap trash: [
    "/Library/Logs/UJAM Install Service",
    "~/Library/Application Support/ujamapp",
    "~/Library/Caches/com.ujam.ujam",
    "~/Library/Caches/com.ujam.ujam.ShipIt",
    "~/Library/Caches/ujamapp-updater",
    "~/Library/HTTPStorages/com.ujam.ujam",
    "~/Library/Preferences/com.ujam.ujam.plist",
    "~/Library/Saved Application State/com.ujam.ujam.savedState",
  ]
end
