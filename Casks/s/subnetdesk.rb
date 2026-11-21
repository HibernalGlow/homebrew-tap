cask "subnetdesk" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.0.0"
  sha256 arm:   "122cbbfbce753e8bc606787a3bcd6506ded381dea2423f9faf027c53730acde1",
         intel: "09a30ce1518e0437296d29100b6bca347d7ec9879a42adef777c79d2346e0750"

  url "https://github.com/zibo-chen/SubnetDesk/releases/download/v#{version}/subnetdesk-#{version}-#{arch}.dmg"
  name "SubnetDesk"
  desc "LAN-only remote desktop built on a RustDesk fork"
  homepage "https://github.com/zibo-chen/SubnetDesk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "SubnetDesk.app"

  uninstall quit: "com.zibochen.subnetdesk"

  # The app keeps config, logs and its LAN peer cache in one directory keyed by
  # its bundle identifier, created on first launch. Nothing else appeared under
  # ~/Library across a launch and a clean quit: no
  # `Preferences/com.zibochen.subnetdesk.plist` (settings live in the TOMLs
  # above), no `Caches/com.zibochen.subnetdesk`, no saved application state and
  # no LaunchAgent, so the container above is the whole footprint.
  zap trash: [
    "~/Library/Application Support/com.zibochen.SubnetDesk",
  ]

  caveats do
    <<~EOS
      Upstream signs this build ad-hoc (no Developer ID, no notarization), and
      Homebrew marks what it installs as quarantined, so the first launch is
      blocked:

        "SubnetDesk.app" cannot be opened because the developer cannot be verified.

      Clear the quarantine (or right-click the app and choose Open once to add a
      user override):

        xattr -dr com.apple.quarantine "#{appdir}/SubnetDesk.app"

      The signature is self-consistent -- `codesign --verify --deep --strict`
      passes on upstream's copy -- so this is an artifact property, not an
      install problem, and the step must be repeated after every
      `brew upgrade --cask subnetdesk`.
    EOS
  end
end
