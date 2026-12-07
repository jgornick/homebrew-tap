cask "unitedpluginsmanager" do
  version "03.03"
  sha256 "8284b71b222f23b347e3ea95e66c7e9b69020cc69997ea7066386b4915363bfd"

  url "https://unitedplugins.b-cdn.net/unitedpluginsmanager/UnitedPluginsManager_#{version.dots_to_underscores}_setupmac.zip"
  name "UnitedPluginsManager"
  desc "Installer, updater and activator for United Plugins audio effects"
  homepage "https://unitedplugins.com/download/"

  livecheck do
    url "https://unitedplugins.com/download/manager?platform=mac"
    regex(/UnitedPluginsManager[._-]v?(\d+(?:[._]\d+)+)[._-]setupmac\.zip/i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      match[1].tr("_", ".")
    end
  end

  auto_updates true
  depends_on :macos

  pkg "UnitedPluginsManager_#{version.dots_to_underscores}_setupmac.pkg"

  # The package's postinstall script deletes the launcher app the package
  # installs, unzips UnitedPluginsManager.app into /Applications/UnitedPlugins
  # and opens it, so the app is not in either receipt. Plugins installed through
  # the manager are separate products and stay installed. So does
  # /Library/Application Support/UnitedPlugins/cacert.pem, which the plugins
  # can use too.
  uninstall quit:    "com.meldaproduction.UnitedPluginsManager",
            pkgutil: [
              "com.UnitedPlugins.UnitedPluginsManager.pkg",
              "com.UnitedPlugins.UnitedPluginsManagerData.pkg",
            ],
            delete:  "/Applications/UnitedPlugins/UnitedPluginsManager.app",
            rmdir:   "/Applications/UnitedPlugins"

  # The manager keeps its data in the Downloader folder. The rest of
  # ~/Library/Application Support/UnitedPlugins and
  # /Users/Shared/Documents/UnitedPlugins belong to the plugins, so zap leaves
  # them.
  zap trash: [
    "~/Library/Application Support/UnitedPlugins/Downloader",
    "~/Library/Logs/pluginmanager_sh_log.txt",
  ]
end
