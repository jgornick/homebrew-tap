cask "owlplug" do
  arch arm: "arm64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "c74893b1485fbf534861a6135c7a99b69deb40eac3098d2d4349118b6dd749d0",
         intel: "284766c006bbcd708367be2fba5f0563f330096fc5150230ef31dad082fd4b82"

  url "https://github.com/DropSnorz/OwlPlug/releases/download/#{version}/OwlPlug-#{version}-osx-#{arch}.dmg"
  name "OwlPlug"
  desc "Manager for VST, AU and LV2 audio plugins"
  homepage "https://owlplug.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "OwlPlug.app"

  zap trash: "~/.owlplug"

  # Homebrew/homebrew-cask declined this cask because the app is not notarized:
  # https://github.com/Homebrew/homebrew-cask/pull/210534
  caveats <<~EOS
    OwlPlug is not notarized by Apple, so macOS blocks it the first time you
    open it. To allow it, try to open it once, then click "Open Anyway" for
    OwlPlug in System Settings > Privacy & Security.
  EOS
end
