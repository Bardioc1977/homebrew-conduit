cask "conduit" do
  version "1.0.2"
  sha256 "88fb07785ee7b5fee9d16716824781d34d824eee49a4862580abacf963c35665"

  url "https://github.com/Bardioc1977/conduit-releases/releases/download/v#{version}/Conduit.#{version}.dmg"
  name "Conduit"
  desc "macOS backup utility powered by rsync with scheduling, snapshots, and bidirectional sync"
  homepage "https://github.com/Bardioc1977/conduit-releases"

  depends_on macos: ">= :tahoe"

  app "Conduit.app"

  zap trash: [
    "~/Library/Application Support/Conduit",
    "~/Library/Preferences/com.conduit.app.plist",
    "~/Library/Caches/com.conduit.app",
  ]
end
