cask "tics" do
  version "0.6.0"
  sha256 "6ced99cfb6c96da7b020dd3c7cdf5746bb88342bc8f8cdbd0043496c1acea976"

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
