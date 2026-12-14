cask "hushpen" do
  version "2.7.1"
  sha256 "b4fe6ac72e4f8ea8526bfe4c8c2e348890a5e27d336fb69f5d2f49347fbd7ada"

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
