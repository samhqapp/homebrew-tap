cask "hushpen" do
  version "2.7.2"
  sha256 "e8c623715b8d80eb7664910dc9005aad07ee59e337ebac443e870011c95be972"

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
