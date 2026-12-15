cask "vela" do
  version "0.7.0"
  sha256 "db03f2c9fae87b1aeea3f98c5835f9c67969069a01b40972240b060dc9ee7690"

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
