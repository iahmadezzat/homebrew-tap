# Written by sfDesk's release workflow for every release, from
# scripts/homebrew-cask.mjs in https://github.com/iahmadezzat/sfdesk.
# Change the cask there: edits made here are replaced by the next release.
cask "sfdesk" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "ee3726caf3f0fd26f272ca6fa0506bc1bc313f3006ce3bf7c29b35bd56e569cf",
         intel: "c6113285021a458c2641cda6498a1d688b82db96332849989df721ed3717b075"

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
