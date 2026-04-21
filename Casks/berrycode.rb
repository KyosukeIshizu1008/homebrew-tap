cask "berrycode" do
  version "0.2.0"
  sha256 "f4b4c7aca04a6e26cf3b2bdbe26e27f04f9a48c7b4abb61b1bb30d79a9ef7e60"

  url "https://github.com/KyosukeIshizu1008/berryscode/releases/download/v#{version}/BerryCode-#{version}-macOS-universal.dmg"
  name "BerryCode"
  desc "The IDE built for the Bevy game engine"
  homepage "https://github.com/KyosukeIshizu1008/berryscode"

  app "BerryCode.app"

  zap trash: [
    "~/Library/Caches/com.berrycode.editor",
    "~/Library/Preferences/com.berrycode.editor.plist",
  ]
end
