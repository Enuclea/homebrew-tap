cask "bulkhead" do
  version "0.3.0"
  sha256 "af468fed8126120b101be3bdb082b6ca6fbd4527b02d4841b200c1d35790bb4e"

  url "https://github.com/Enuclea/Bulkhead/releases/download/v#{version}/Bulkhead-#{version}-arm64.dmg"
  name "Bulkhead"
  desc "Workspace-isolated browser for multi-organization work"
  homepage "https://runbulkhead.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Bulkhead.app"

  zap trash: [
    "~/Library/Application Support/Bulkhead",
    "~/Library/Caches/com.enuclea.bulkhead",
    "~/Library/Logs/Bulkhead",
    "~/Library/Preferences/com.enuclea.bulkhead.plist",
    "~/Library/Saved Application State/com.enuclea.bulkhead.savedState",
  ]
end
