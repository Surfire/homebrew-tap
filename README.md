# Surfire Homebrew Tap

Official Homebrew Tap for [Lumen](https://github.com/Surfire/Lumen) — millisecond whole-disk search, Open/Save Quick Switch, matched-page PDF preview, and private offline AI for Apple Silicon Macs (macOS 14+).

## Install

```sh
brew install --cask --no-quarantine surfire/tap/lumen
```

> `--no-quarantine` avoids macOS Gatekeeper blocking the unsigned community build on first launch. If you already installed without it, run:
> ```sh
> xattr -dr com.apple.quarantine /Applications/Lumen.app
> ```

## Upgrade & Uninstall

```sh
# Upgrade
brew upgrade --cask --no-quarantine lumen

# Uninstall (keep local indexes & preferences)
brew uninstall --cask lumen

# Full removal including indexes & preferences
brew uninstall --cask --zap lumen
```
