cask "nowboard" do
  version "1.15,22"
  sha256 "a4441baf62e0b10d23c7b9dd60bdc5ff416f18481e6367d378933f4f12c92bfe"

  url "https://usenowboard.com/downloads/Nowboard-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Nowboard"
  desc "Calm board for your day: Today, Backlog, Done"
  homepage "https://usenowboard.com/"

  livecheck do
    skip "Updated by Nowboard's release script"
  end

  depends_on macos: :sonoma

  app "Nowboard.app"

  zap trash: [
    "~/Library/Application Support/Nowboard",
    "~/Library/Preferences/com.nestoririondo.nowboard.swiftui.plist",
    "~/Library/Saved Application State/com.nestoririondo.nowboard.swiftui.savedState",
  ]
end
