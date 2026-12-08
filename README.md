# Surfire Homebrew Tap

Official Homebrew Tap for **Surfire** macOS Apple Silicon (macOS 14+) apps:

- **[Lumen](https://github.com/Surfire/Lumen)** — millisecond whole-disk search, Open/Save Quick Switch, matched-page PDF preview, and private offline AI launcher.
- **[Mira](https://github.com/Surfire/Mira)** — personal multi-node, multimodal local AI hub for Apple Silicon (`Splash` / `MLX`), ephemeral remote `WSL` / Linux CUDA nodes, and elastic cloud GPUs (includes `Mira.app`, `WidgetKit` widgets, and the `mira` CLI).

## Install

```sh
# Install Lumen
brew install --cask --no-quarantine surfire/tap/lumen

# Install Mira (desktop app + desktop widgets + `mira` CLI)
brew install --cask --no-quarantine surfire/tap/mira
```

> `--no-quarantine` avoids macOS Gatekeeper blocking unsigned community builds on first launch. If you already installed without it, run:
> ```sh
> xattr -dr com.apple.quarantine /Applications/Lumen.app
> xattr -dr com.apple.quarantine /Applications/Mira.app
> ```

## Upgrade & Uninstall

```sh
# Upgrade
brew upgrade --cask --no-quarantine lumen
brew upgrade --cask --no-quarantine mira

# Uninstall (keep local indexes, configs & data)
brew uninstall --cask lumen
brew uninstall --cask mira

# Full removal including configs & data
brew uninstall --cask --zap lumen
brew uninstall --cask --zap mira
```
