cask "mira" do
  version "0.4.0"
  sha256 "f32f7d029b0c49b4591e590e1dce88d9469850c4d767432ee737a50cd85a3e21"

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
