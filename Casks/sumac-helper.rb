cask "sumac-helper" do
  version "1.2.2"
  sha256 "670dc2c83d21dc93f53d4a03879b79e872b8bf22026c6eb90bf8cf060df8ca7d"

  url "https://skootaman.uk/sumac/SuMac-Helper-#{version}.dmg"
  name "SuMac Helper"
  desc "Lets SuMac Terminal on an iPhone or iPad open a terminal here"
  homepage "https://skootaman.uk/sumac/"

  livecheck do
    url "https://skootaman.uk/sumac/helper.json"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SuMac Helper.app"

  uninstall quit: "com.ed1t.sumac.mac"

  zap trash: [
    "~/Library/Application Support/SuMac",
    "~/Library/Preferences/com.ed1t.sumac.mac.plist",
  ]
end
