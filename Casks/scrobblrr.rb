cask "scrobblrr" do
  version "1.2.2"
  sha256 "25e041e837a424902328794136ca5ea769d22f1e5aadb55a64b4733062500b52"

  url "https://github.com/lyricalsoul/Scrobblrr/releases/download/#{version}/Scrobblrr.zip"
  name "Scrobblrr"
  desc "Menu bar last.fm scrobbler for Apple Music"
  homepage "https://lyricalsoul.io/scrobblrr"

  livecheck do
    url "https://lyricalsoul.io/scrobblrr/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Scrobblr.app"

  zap trash: [
    "~/Library/Caches/io.lyricalsoul.Scrobblrr",
    "~/Library/Containers/io.lyricalsoul.Scrobblrr",
    "~/Library/Preferences/io.lyricalsoul.Scrobblrr.plist",
  ]
end
