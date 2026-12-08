cask "switch" do
  version "3.15.0"
  sha256 "0b871a4d6c1c693c5d0ef1146e9332b7b91128b1554b23889349b15ae68107ee"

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
