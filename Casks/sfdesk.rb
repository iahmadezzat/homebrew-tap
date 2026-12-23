# Written by sfDesk's release workflow for every release, from
# scripts/homebrew-cask.mjs in https://github.com/iahmadezzat/sfdesk.
# Change the cask there: edits made here are replaced by the next release.
cask "sfdesk" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "c839c4380b34fb417dd3efcad318a4a0e4970d89f9c9b2dfae70135ffef55552",
         intel: "36cbbaeff59eabf37c7ad97a103d379d83a965654639602f3ebcd1c2fc66f0f7"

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
