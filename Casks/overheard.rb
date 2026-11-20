cask "overheard" do
  version "0.4"
  sha256 "ba4f6e9c26d00965893fc611cd32cf3a479d239fbada9ef6ba14ba12b7e0606c"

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
