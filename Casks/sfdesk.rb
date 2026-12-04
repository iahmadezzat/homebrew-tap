# Written by sfDesk's release workflow for every release, from
# scripts/homebrew-cask.mjs in https://github.com/iahmadezzat/sfdesk.
# Change the cask there: edits made here are replaced by the next release.
cask "sfdesk" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "6ce1591bb23f5cdd203e5e611521213eb1b1d383640ba61e37a99f094fadf311",
         intel: "c5239c2af1f548c6694a3ee89b58ffbeef09618f88e82c51cee62fff8c8e8dae"

  url "https://github.com/iahmadezzat/sfdesk/releases/download/v#{version}/sfDesk_#{version}_#{arch}.dmg"
  name "sfDesk"
  desc "Desktop app for the Salesforce CLI"
  homepage "https://github.com/iahmadezzat/sfdesk"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "sfDesk.app"

  zap trash: [
    "~/Library/Application Support/io.github.iahmadezzat.sfdesk",
    "~/Library/Caches/io.github.iahmadezzat.sfdesk",
    "~/Library/HTTPStorages/io.github.iahmadezzat.sfdesk",
    "~/Library/Preferences/io.github.iahmadezzat.sfdesk.plist",
    "~/Library/Saved Application State/io.github.iahmadezzat.sfdesk.savedState",
    "~/Library/WebKit/io.github.iahmadezzat.sfdesk",
  ]
end
