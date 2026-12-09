cask "bulkhead" do
  version "0.1.2"
  sha256 "5a4a72c75ffcd4f06329f4d1b61d2dae7c1c59caf34ab8d5f6d897869045e4fd"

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
