cask "hushpen" do
  version "2.9.0"
  sha256 "ea6c46c474b4973c06615aeb90464e9acf93adb49729da85fdfd3e209c38f781"

  url "https://github.com/samhqapp/hushpen/releases/download/v#{version}/Hushpen-#{version}-macos-arm64.zip"
  name "Hushpen"
  desc "Local speech-to-text dictation and file transcription"
  homepage "https://hushpen.samhq.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hushpen.app"

  zap trash: [
    "~/Library/Application Support/Hushpen",
    "~/Library/Preferences/io.github.surajmandalcell.hushpen.plist",
  ]
end
