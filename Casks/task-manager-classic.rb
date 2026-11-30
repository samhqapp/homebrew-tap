cask "task-manager-classic" do
  version "0.1.5"
  sha256 "51bcf22396f5a1e741bf50f5bbf4bdd9807ed17e6c20ed1ae2f9b0a18f010705"

  url "https://github.com/samhqapp/releases/releases/download/taskmanagerclassic-v#{version}/TaskManagerClassic-#{version}.dmg",
      verified: "github.com/samhqapp/releases/"
  name "Task Manager Classic"
  desc "Windows 7 style task manager"
  homepage "https://taskmanager.samhq.app/"

  livecheck do
    url "https://api.samhq.app/appcast/taskmanagerclassic.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Task Manager Classic.app"

  zap trash: [
    "~/Library/Caches/com.surajmandal.taskmanager.free",
    "~/Library/HTTPStorages/com.surajmandal.taskmanager.free",
    "~/Library/Preferences/com.surajmandal.taskmanager.free.plist",
  ]
end
