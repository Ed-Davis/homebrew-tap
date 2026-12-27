cask "sumac-helper" do
  version "1.2"
  sha256 "583c135861b622cb8a585525bc1f92a629683e290813d31d0c46c31d3ab6d936"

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
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SuMac Helper.app"

  uninstall quit: "com.ed1t.sumac.mac"

  zap trash: [
    "~/Library/Application Support/SuMac",
    "~/Library/Preferences/com.ed1t.sumac.mac.plist",
  ]
end
