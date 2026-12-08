cask "bulkhead" do
  version "0.1.0"
  sha256 "224d9ec10060af74cc8f4fd765a91e16da3fc53bff55d6af6092d7dcab7dce9d"

  url "https://github.com/Enuclea/Bulkhead/releases/download/v#{version}/Bulkhead-#{version}-arm64.dmg",
      verified: "github.com/Enuclea/Bulkhead/"
  name "Bulkhead"
  desc "Workspace-isolated browser for multi-organization work"
  homepage "https://runbulkhead.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Bulkhead.app"

  zap trash: [
    "~/Library/Application Support/Bulkhead",
    "~/Library/Caches/com.enuclea.bulkhead",
    "~/Library/Logs/Bulkhead",
    "~/Library/Preferences/com.enuclea.bulkhead.plist",
    "~/Library/Saved Application State/com.enuclea.bulkhead.savedState",
  ]
end
