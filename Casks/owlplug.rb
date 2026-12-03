cask "owlplug" do
  arch arm: "arm64", intel: "x64"

  version "2.1.1"
  sha256 arm:   "1811b32438d907b122a216aaec97afd675e3af2cdb0ca4f9b91c5882c7b2b721",
         intel: "0146729ab3db849e1bb931e95e6a9754d9a1ccf0566d45fcfc3db14661e45efa"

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
