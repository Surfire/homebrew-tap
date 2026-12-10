# Surfire Homebrew Tap

Official Homebrew Tap for **Surfire** macOS Apple Silicon apps:

- **[Lumen](https://github.com/Surfire/Lumen)** — millisecond whole-disk search, Open/Save Quick Switch, matched-page PDF preview, and private offline AI launcher (macOS 14+).
- **[Mira](https://github.com/Surfire/Mira)** — personal multi-node, multimodal local AI hub for Apple Silicon (`Splash` / `MLX`), ephemeral remote `WSL` / Linux CUDA nodes, and elastic cloud GPUs (includes `Mira.app`, `WidgetKit` widgets, and the `mira` CLI; macOS 14+).
- **[Vela](https://github.com/Surfire/Vela)** — non-intrusive 120Hz virtual display & low-latency QUIC remote desktop for macOS, Windows, and Android (`VelaHost.app`; macOS 15+).

## Install

```sh
# Install Lumen
brew install --cask --no-quarantine surfire/tap/lumen

# Install Mira (desktop app + desktop widgets + `mira` CLI)
brew install --cask --no-quarantine surfire/tap/mira

# Install Vela Host (macOS 15+ Apple Silicon)
brew install --cask --no-quarantine surfire/tap/vela
```

> `--no-quarantine` avoids macOS Gatekeeper blocking unsigned community builds on first launch. If you already installed without it, run:
> ```sh
> xattr -dr com.apple.quarantine /Applications/Lumen.app
> xattr -dr com.apple.quarantine /Applications/Mira.app
> xattr -dr com.apple.quarantine /Applications/VelaHost.app
> ```

## Upgrade & Uninstall

```sh
# Upgrade
brew upgrade --cask --no-quarantine lumen
brew upgrade --cask --no-quarantine mira
brew upgrade --cask --no-quarantine vela

# Uninstall (keep local indexes, configs & data)
brew uninstall --cask lumen
brew uninstall --cask mira
brew uninstall --cask vela

# Full removal including configs & data
brew uninstall --cask --zap lumen
brew uninstall --cask --zap mira
brew uninstall --cask --zap vela
```
