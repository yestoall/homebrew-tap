cask "tics" do
  version "0.4.2"
  sha256 "613e96fb8c77f2a74689893f4085750d69e5f451d8280f83cd8433bb99190685"

  url "https://github.com/yestoall/tics/releases/download/v#{version}/TICS.dmg"
  name "TICS"
  desc "Mechanical keyboard and mouse sounds as you type and click"
  homepage "https://github.com/yestoall/tics"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tics.app"

  uninstall quit: "com.yestoall.tics"

  zap trash: [
    "~/Library/HTTPStorages/com.yestoall.tics",
    "~/Library/Preferences/com.yestoall.tics.plist",
  ]
end
