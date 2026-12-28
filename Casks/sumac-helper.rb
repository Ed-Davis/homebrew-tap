cask "sumac-helper" do
  version "1.2.1"
  sha256 "d10ee23078707421d06758603de2d7218a5f0c7e0c53c85a185ac111311f111f"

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
