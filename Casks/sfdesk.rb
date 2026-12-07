# Written by sfDesk's release workflow for every release, from
# scripts/homebrew-cask.mjs in https://github.com/iahmadezzat/sfdesk.
# Change the cask there: edits made here are replaced by the next release.
cask "sfdesk" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.8"
  sha256 arm:   "fc756dbcdf07c7aebbaad213683374fabf506ec9406162c9aed5bcf58c97c682",
         intel: "6acf3212d4f375e303be3eed793bb9e6c40865c4c7bd69a8b6b00392f411b16e"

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
