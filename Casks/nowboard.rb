cask "nowboard" do
  version "1.17.1,25"
  sha256 "d00b563c290255ee9e41651ddb3b6bc6598fb902a9670c889d264b1f3bf99082"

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
