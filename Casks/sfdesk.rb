# Written by sfDesk's release workflow for every release, from
# scripts/homebrew-cask.mjs in https://github.com/iahmadezzat/sfdesk.
# Change the cask there: edits made here are replaced by the next release.
cask "sfdesk" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "4934ad13ae6588cb99d8c656d5b4cb95dc47c970226dddcd2ce898f2fb1f2054",
         intel: "6113d1de22771a65a440e2419ade55619b57b690471aa52a3c77596cd329f30d"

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
