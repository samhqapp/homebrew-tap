cask "switch" do
  version "3.16.0"
  sha256 "146c55279537147c7629d3e383c1817681a81d391ecee91f8e6c8bc3f9d8cf0d"

  url "https://github.com/samhqapp/switch/releases/download/v#{version}/Switch-v#{version}-mac-arm64.dmg"
  name "Switch"
  desc "Menu bar app for coding tool logins and usage"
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
