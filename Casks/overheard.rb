cask "overheard" do
  version "0.5.1"
  sha256 "5d3d88dbf8c3c540c8c75f8c2162f2d8011bd849599ec5058ec699d322366c2e"

  url "https://github.com/anonbeat1/overheard/releases/download/v#{version}/Overheard-#{version}.dmg"
  name "Overheard"
  desc "Menu bar meeting recorder with transcripts you can query from Claude"
  homepage "https://getoverheard.dev/"

  livecheck do
    url "https://getoverheard.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Overheard.app"

  # ~/Meetings holds the user's recordings and is never removed
  zap trash: [
    "~/Library/Application Support/Overheard",
    "~/Library/Caches/com.anonbeat.overheard",
    "~/Library/HTTPStorages/com.anonbeat.overheard",
    "~/Library/Preferences/com.anonbeat.overheard.plist",
  ]
end
