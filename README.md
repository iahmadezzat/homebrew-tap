# Homebrew tap for sfDesk

[sfDesk](https://github.com/iahmadezzat/sfdesk) is a friendly desktop app for the Salesforce CLI. Install it on a Mac with:

```sh
brew install --cask iahmadezzat/tap/sfdesk
```

The app updates itself, so `brew upgrade` leaves it alone. To remove it, run `brew uninstall --cask sfdesk`, or `brew uninstall --zap --cask sfdesk` to also delete its settings. The Salesforce CLI and your org sign-ins stay either way.

## How the cask is kept up to date

sfDesk's release workflow rewrites `Casks/sfdesk.rb` for every release, with the checksums of both Mac disk images, and pushes it here. The file comes from [`scripts/homebrew-cask.mjs`](https://github.com/iahmadezzat/sfdesk/blob/main/scripts/homebrew-cask.mjs) in the sfDesk repository, so change the cask there. Every push here installs the cask on Apple silicon and Intel to check it.

sfDesk is a community project. It is not made by, endorsed by or affiliated with Salesforce.
