class Berrycode < Formula
  desc "The IDE built for the Bevy game engine"
  homepage "https://github.com/KyosukeIshizu1008/berryscode"
  version "0.2.0"
  license "MIT"

  if OS.linux?
    url "https://github.com/KyosukeIshizu1008/berryscode/releases/download/v0.2.0/berrycode-0.2.0-linux-x86_64.tar.gz"
    sha256 "ce638b12a4dfe385cef054cf8069c66690826b9a0ca66e9c7d8c70561a276dc8"
  end

  def install
    bin.install "berrycode"
    share.install "assets" if File.directory?("assets")
  end

  test do
    assert_predicate bin/"berrycode", :exist?
  end
end
