cask "hushpen" do
  version "2.8.0"
  sha256 "e965dff5f1e169aa8e1262e5ac8958f1f4462e5b484501439bbc7443ceab3661"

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
