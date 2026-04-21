class Berrycode < Formula
  desc "The IDE built for the Bevy game engine"
  homepage "https://github.com/KyosukeIshizu1008/berryscode"
  version "0.2.0"
  license "MIT"

  if OS.mac?
    url "https://github.com/KyosukeIshizu1008/berryscode/releases/download/v0.2.0/BerryCode-0.2.0-macOS-universal.dmg"
    sha256 "f4b4c7aca04a6e26cf3b2bdbe26e27f04f9a48c7b4abb61b1bb30d79a9ef7e60"
  elsif OS.linux?
    url "https://github.com/KyosukeIshizu1008/berryscode/releases/download/v0.2.0/berrycode-0.2.0-linux-x86_64.tar.gz"
    sha256 "ce638b12a4dfe385cef054cf8069c66690826b9a0ca66e9c7d8c70561a276dc8"
  end

  def install
    if OS.mac?
      prefix.install "BerryCode.app"
      bin.write_exec_script prefix/"BerryCode.app/Contents/MacOS/berrycode"
    elsif OS.linux?
      bin.install "berrycode"
      share.install "assets" if File.directory?("assets")
    end
  end

  test do
    assert_predicate bin/"berrycode", :exist?
  end
end
