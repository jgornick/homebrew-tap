cask "muse-sessions" do
  version "3.1.9"
  sha256 "d693fa4c3951f3068b7ea443100083a39f3c74f74d22630105f9e2c8f5ba5b6e"

  url "https://museapp.sfo3.cdn.digitaloceanspaces.com/app/prod/Muse-#{version}.dmg",
      verified: "museapp.sfo3.cdn.digitaloceanspaces.com/app/prod/"
  name "Muse"
  desc "Real-time remote music collaboration"
  homepage "https://musesessions.co/"

  livecheck do
    url "https://musesessions.co/download"
    regex(/href=.*?Muse[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :monterey

  pkg "Muse-macos-universal-#{version}.pkg"

  # The package's postinstall script copies the audio drivers and plugins out of
  # /Library/Muse, so they are not in its receipt. These paths come from that
  # script and from the vendor's MuseUninstall.app.
  uninstall quit:    "com.introspect.muse-app",
            pkgutil: "com\\.Muse\\.[0-9.]+",
            delete:  [
              "/Applications/Muse.app",
              "/Library/Application Support/Avid/Audio/Plug-Ins/MusePlugin.aaxplugin",
              "/Library/Application Support/Avid/Audio/Plug-Ins/MuseRecordingPlugin.aaxplugin",
              "/Library/Audio/Plug-Ins/Components/MusePlugin.component",
              "/Library/Audio/Plug-Ins/Components/MuseRecordingPlugin.component",
              "/Library/Audio/Plug-Ins/HAL/muse_audio_drivers_ver",
              "/Library/Audio/Plug-Ins/HAL/MuseAudioShare.driver",
              "/Library/Audio/Plug-Ins/HAL/MuseDAWBridge.driver",
              "/Library/Audio/Plug-Ins/HAL/MuseRecording.driver",
              "/Library/Audio/Plug-Ins/VST3/MusePlugin v2.vst3",
              "/Library/Audio/Plug-Ins/VST3/MusePlugin.vst3",
              "/Library/Audio/Plug-Ins/VST3/MuseRecordingPlugin.vst3",
              "/Library/Muse",
            ]

  zap trash: [
    "~/Library/Application Support/muse-app",
    "~/Library/Caches/com.introspect.muse-app",
    "~/Library/Caches/com.introspect.muse-app.ShipIt",
    "~/Library/Preferences/com.introspect.muse-app.plist",
    "~/Library/Saved Application State/com.introspect.muse-app.savedState",
  ]

  caveats do
    reboot
  end
end
