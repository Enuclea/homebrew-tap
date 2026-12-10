cask "bulkhead" do
  version "0.2.0"
  sha256 "8b72b5d23bc8433430a4cc08957f410563daf00f53f2b746ea4c94fe864b6a45"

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
