# Homebrew tap

Mac apps by Néstor Iriondo, for [Homebrew](https://brew.sh).

```sh
brew install --cask nestoririondo/tap/nowboard
```

- **Nowboard**: a calm board for your day. <https://nowboard.nestoririondo.com/>

Your tasks are Markdown files in a folder you choose; `brew uninstall --zap` removes the app and its settings, never your task files.

The cask is updated by Nowboard's release script (`apple/scripts/release-mac.sh`), which writes the new version, build number and checksum here.
