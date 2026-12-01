cask "nowboard" do
  version "1.4,8"
  sha256 "4e80cec854dc975427f75e3fc29b0ff294a8ae6a54091256e7140ed4aec878d6"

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
