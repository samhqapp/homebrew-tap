cask "task-manager-classic" do
  version "0.1.8"
  sha256 "32f6dca691423c248a99bf3fb30a7038cf1c120545a9db7e629204cb5dc4c2f5"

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
