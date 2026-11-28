cask "nowboard" do
  version "1.1,3"
  sha256 "d26ce758f3703361f455eb16afa1795afb740cff9c39f2f5bb70d330b2402e64"

  url "https://nowboard.nestoririondo.com/downloads/Nowboard-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Nowboard"
  desc "Calm board for your day: Today, Backlog, Done"
  homepage "https://nowboard.nestoririondo.com/"

  livecheck do
    skip "Updated by Nowboard's release script"
  end

  depends_on macos: :sonoma

  app "Nowboard.app"

  zap trash: [
    "~/Library/Preferences/com.nestoririondo.nowboard.swiftui.plist",
    "~/Library/Saved Application State/com.nestoririondo.nowboard.swiftui.savedState",
  ]
end
