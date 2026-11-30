cask "nowboard" do
  version "1.3.1,6"
  sha256 "1d13a829e7211329650142d632538489be7c37894a4f2c6e016122d3e7bf660f"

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
