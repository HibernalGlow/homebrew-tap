cask "pipixiv" do
  version "2.6.1"
  sha256 "c2369b402db3df9de6b655e744879f40d230612b37b5766801df5a8a1c5e5372"

  url "https://github.com/darriousliu/PiPixiv/releases/download/v#{version}/PiPixiv-v#{version}-macos-arm64.dmg"
  name "PiPixiv"
  desc "Third-party Pixiv client built with Compose Multiplatform, with direct connections from mainland China"
  homepage "https://github.com/darriousliu/PiPixiv"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)*)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "PiPixiv.app"

  uninstall quit: "com.mrl.pixiv"

  # Measured after launching and quitting 2.6.1: the SQLite database (with
  # -wal/-shm/.lck sidecars) and the MMKV settings/block list both live under
  # this single path. No Preferences, Caches, Containers or savedState entry
  # appeared. Images the user downloads to a custom folder are not covered.
  zap trash: "~/Library/Application Support/PiPixiv"

  caveats do
    <<~EOS
      Upstream signs PiPixiv ad-hoc: the bundle has no Developer ID and is
      not notarized. Gatekeeper blocks the first launch of a quarantined copy.
      Clear the quarantine attribute before opening:

        xattr -dr com.apple.quarantine "#{appdir}/PiPixiv.app"

      Upgrades fetch a fresh quarantined copy, so repeat this after each
      `brew upgrade --cask pipixiv`.
    EOS
  end
end
