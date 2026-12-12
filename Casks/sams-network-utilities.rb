cask "sams-network-utilities" do
  version "1.3.0"
  sha256 "6e4f4cee46fbe030df98204161d3a5bb592277914e3ece351b8dd64971ee61bc"

  url "https://github.com/samhqapp/releases/releases/download/nettoys-v#{version}/SamsNetworkUtilities-#{version}.dmg",
      verified: "github.com/samhqapp/releases/"
  name "Sam's Network Utilities"
  desc "Network scanner, diagnostics, and Wi-Fi tools for the menu bar"
  homepage "https://networkutilities.samhq.app/"

  livecheck do
    url "https://api.samhq.app/appcast/nettoys.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Sam's Network Utilities.app"

  zap trash: [
    "~/Library/Application Support/MacPowerToys/NetToys",
    "~/Library/Application Support/Sam's Network Utilities",
    "~/Library/Caches/com.surajmandal.nettoys",
    "~/Library/HTTPStorages/com.surajmandal.nettoys",
    "~/Library/Preferences/com.surajmandal.nettoys.plist",
  ]
end
