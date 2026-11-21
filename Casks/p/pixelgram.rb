cask "pixelgram" do
  version "0.54.2"
  sha256 "cff3a7ca132064648fa17972a70a737a80baf050b61b4f46ea5ea03e6cc2c714"

  url "https://github.com/JettaXP/pixelGram/releases/download/v#{version}/pixelGram-#{version}-macos-arm64.dmg"
  name "pixelGram"
  desc "Telegram desktop client built with Kotlin and Material 3 Expressive"
  homepage "https://github.com/JettaXP/pixelGram"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "pixelGram.app"

  # Measured after launching and quitting 0.54.2: settings, the TDLib
  # database/files, logs and native libraries all live under this one path.
  zap trash: "~/Library/Application Support/pixelgram"

  caveats do
    <<~EOS
      Upstream signs pixelGram ad-hoc: the bundle has no Developer ID and is
      not notarized. Gatekeeper blocks the first launch of a quarantined copy.
      Clear the quarantine attribute before opening:

        xattr -dr com.apple.quarantine "#{appdir}/pixelGram.app"

      Upgrades fetch a fresh quarantined copy, so repeat this after each
      `brew upgrade --cask pixelgram`.

      macOS may withhold notification permission from ad-hoc builds; pixelGram
      then falls back to its in-app notification style.
    EOS
  end
end
