cask "mira" do
  version "0.6.0"
  sha256 "0be25cb8e0cfb54b0823b4a60a4018a6c74c8e43c63c51bd3f45b280e153dabe"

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
      mira diagnose --fix
  EOS

  uninstall quit: "io.mira.studio"

  zap trash: [
    "~/.config/mira",
    "~/.local/share/mira",
    "~/Library/Preferences/io.mira.studio.plist",
  ]
end
