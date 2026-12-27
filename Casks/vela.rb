cask "vela" do
  version "0.8.7"
  sha256 "3635e507e071ca2251a21f1e512cb36494d7c2a062c1c05039decb5112b54295"

  url "https://github.com/Surfire/Vela/releases/download/v#{version}/Vela-macos-arm64.zip"
  name "Vela"
  name "Vela Host"
  desc "Non-intrusive 120Hz virtual display & remote desktop for macOS, Windows, and Android"
  homepage "https://github.com/Surfire/Vela"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "VelaHost.app"

  caveats <<~EOS
    Community ad-hoc builds (without Apple Developer ID notarization) may trigger
    macOS Gatekeeper on first launch. Install with --no-quarantine or run once:
      xattr -dr com.apple.quarantine "/Applications/VelaHost.app"

    To keep Accessibility & Screen Recording permissions across in-app updates,
    create a persistent local signing certificate once:
      https://github.com/Surfire/Vela/blob/main/scripts/setup-local-signing.sh
  EOS

  uninstall quit: "app.vela.host"

  zap trash: [
    "~/Library/Application Support/Vela",
    "~/Library/Preferences/app.vela.host.plist",
  ]
end
