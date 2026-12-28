# Skootaman's Homebrew tap

Mac software by Ed Davis (Skootaman), for [Homebrew](https://brew.sh).

## SuMac Helper

The free Mac companion to SuMac Terminal, for opening your Mac's terminal from your iPhone or iPad. It needs an Apple silicon or Intel Mac with macOS 14 or later.

```
brew install --cask ed-davis/tap/sumac-helper
```

Then open SuMac Helper from Applications and choose **Pair iPhone/iPad…** from its menu bar icon. There's a guide at [skootaman.uk](https://skootaman.uk/sumac/guide/).

To remove it: `brew uninstall --cask sumac-helper`. Add `--zap` to take away its pairings and settings too.

For Linux, see [the download page](https://skootaman.uk/sumac/#linux).

## A new version

Change `version` and `sha256` in `Casks/sumac-helper.rb` to match [helper.json](https://skootaman.uk/sumac/helper.json). Every push is checked by installing it on a real Mac.
