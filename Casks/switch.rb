cask "switch" do
  version "3.12.0"
  sha256 "8b111c98088521ca5457b99b85ed9f7cef3eaba9d65407b1097e47277f9662ac"

  url "https://github.com/samhqapp/switch/releases/download/v#{version}/Switch-v#{version}-mac-arm64.dmg"
  name "Switch"
  desc "Menu bar manager for AI coding accounts, usage, and limits"
  homepage "https://switch.samhq.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Switch.app"

  uninstall quit: "com.mandalsuraj.ai-manager"

  zap trash: [
    "~/.switch",
    "~/Library/Caches/com.mandalsuraj.ai-manager",
    "~/Library/HTTPStorages/com.mandalsuraj.ai-manager",
    "~/Library/Preferences/com.mandalsuraj.ai-manager.plist",
  ]
end
