cask "sams-partition-master" do
  version "1.0.7"
  sha256 "257e31c2ece785d9d04f84fb3075fb1d07b87ff4e7d35b9af4b4f3cc516ced52"

  url "https://github.com/samhqapp/releases/releases/download/samspartitionmaster-v#{version}/SamsPartitionMaster-#{version}.dmg",
      verified: "github.com/samhqapp/releases/"
  name "Sam's Partition Master"
  desc "Partition, format, and image disks"
  homepage "https://partitionmaster.samhq.app/"

  livecheck do
    url "https://api.samhq.app/appcast/samspartitionmaster.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Sam's Partition Master.app"

  uninstall launchctl: "com.surajmandal.samspartitionmaster.helper",
            quit:      "com.surajmandal.samspartitionmaster"

  zap trash: [
    "/Library/Application Support/Sams Partition Master",
    "/Library/Logs/Sams Partition Master",
    "~/Library/Application Support/Sams Partition Master",
    "~/Library/Caches/com.surajmandal.samspartitionmaster",
    "~/Library/HTTPStorages/com.surajmandal.samspartitionmaster",
    "~/Library/Logs/Sams Partition Master",
    "~/Library/Preferences/com.surajmandal.samspartitionmaster.plist",
  ]
end
