cask "conduit" do
  version "1.0.3"
  sha256 "f1835d9d827bd65a8db91972d37a694d07f392bc098624e0175f8be7ba5dbc8a"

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
