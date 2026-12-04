cask "nowboard" do
  version "1.5.1,11"
  sha256 "00e6365645686ec1340c14e299f07844bad67a5e05e0ec84db04cb2b948559eb"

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
