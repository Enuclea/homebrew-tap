cask "bulkhead" do
  version "0.1.1"
  sha256 "c47f53a9addb7a8007ac1b0d3bcecded4699b398e13e7fe6f0307f30c83874cf"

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
