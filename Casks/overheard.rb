cask "overheard" do
  version "0.5"
  sha256 "d3a8d64bb720a1084426538bf20a9cf6132c273498d02874e7e8379be42966c9"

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
