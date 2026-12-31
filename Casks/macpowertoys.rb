cask "macpowertoys" do
  version "3.0.0"
  sha256 "312072834aa4b8769aa7f5d6a52c96f248be04b578afdd38a318c18046f422b9"

  url "https://github.com/samhqapp/macpowertoys/releases/download/v#{version}/MacPowerToys-#{version}.dmg"
  name "MacPowerToys"
  desc "Ruler, color picker, text extractor, window control, and other utilities"
  homepage "https://macpowertoys.samhq.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MacPowerToys.app"

  uninstall launchctl: "com.surajmandal.macpowertoys.helper",
            quit:      "com.surajmandal.macpowertoys",
            delete:    [
              "/Library/LaunchDaemons/com.surajmandal.macpowertoys.helper.plist",
              "/Library/PrivilegedHelperTools/com.surajmandal.macpowertoys.helper",
            ]

  zap trash: [
    "~/Library/Application Support/MacPowerToys",
    "~/Library/Caches/com.surajmandal.macpowertoys",
    "~/Library/HTTPStorages/com.surajmandal.macpowertoys",
    "~/Library/Logs/MacPowerToys",
    "~/Library/Preferences/com.surajmandal.macpowertoys.plist",
  ]
end
