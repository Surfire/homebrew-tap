cask "mira" do
  version "0.2.0"
  sha256 "776473f6263f1805e9de0560af928811275e64bb831165f5c89ed22d037890d0"

  url "https://github.com/Surfire/Mira/releases/download/v#{version}/Mira-macos-arm64.zip"
  name "Mira"
  desc "Personal multi-node, multimodal local AI hub for Apple Silicon, CUDA & cloud GPUs"
  homepage "https://github.com/Surfire/Mira"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mira.app"
  binary "#{appdir}/Mira.app/Contents/Helpers/mira"

  caveats <<~EOS
    Community ad-hoc builds (without Apple Developer ID notarization) may trigger
    macOS Gatekeeper on first launch. Install with --no-quarantine or run once:
      xattr -dr com.apple.quarantine "/Applications/Mira.app"

    Quick start:
      brew install incoai/tap/splash
      mkdir -p ~/.config/mira && mira init-config > ~/.config/mira/mira.toml
      mira diagnose
  EOS

  uninstall quit: "io.mira.studio"

  zap trash: [
    "~/.config/mira",
    "~/.local/share/mira",
    "~/Library/Preferences/io.mira.studio.plist",
  ]
end
