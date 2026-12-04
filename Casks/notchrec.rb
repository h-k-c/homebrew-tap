cask "notchrec" do
  version "1.0.1"
  sha256 "678157aacea452577d5fb6d6d8a6e06131db5fd6b4b6a784502b4aacab5d7df6"

  url "https://github.com/h-k-c/notchrec/releases/download/v#{version}/NotchRec-#{version}.zip"
  name "NotchRec"
  desc "Lightweight native macOS screen recorder that lives in the notch"
  homepage "https://github.com/h-k-c/notchrec"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "NotchRec.app"

  zap trash: [
    "~/Library/Preferences/com.notchrec.app.plist",
    "~/Library/Caches/com.notchrec.app",
    "~/Library/Saved Application State/com.notchrec.app.savedState",
    "~/Movies/NotchRec",
  ]
end
