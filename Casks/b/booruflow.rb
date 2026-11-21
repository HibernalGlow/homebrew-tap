cask "booruflow" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.2+42"
  sha256 arm:   "b5e0b3e0e4d6921285dfe18a9c9179055a1dc0f812fe9f4ccdc10cf388f13ebb",
         intel: "c05428945238d5b6ce586fb2145f3bdc3b0c89953305d47ceded7c6147031789"

  url "https://github.com/normalllll/BooruFlow/releases/download/v#{version}/macos-#{arch}-nosigned.zip"
  name "BooruFlow"
  desc "Booru client and image downloader"
  homepage "https://github.com/normalllll/BooruFlow"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+\+\d+)$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "BooruFlow.app"

  uninstall quit: "io.github.normalllll.booruflow"

  # Sandboxed (com.apple.security.app-sandbox), so state lands inside the
  # container keyed by `io.github.normalllll.booruflow`. The container root is
  # deliberately not listed: its Data/ directory contains symlinks to the real
  # user Desktop, Documents, Downloads, Movies, Music and Pictures.
  #
  # Measured across a launch and clean quit:
  # - Application Support holds Hive key-value stores (`settings.hive`,
  #   `booru_credentials.hive`, `discovery_tags.hive`) and `downloads.db`.
  # - Caches holds `flutter_engine` shader caches and `io.github.normalllll.booruflow`.
  zap trash: [
    "~/Library/Application Scripts/io.github.normalllll.booruflow",
    "~/Library/Containers/io.github.normalllll.booruflow/Data/Library/Application Support/io.github.normalllll.booruflow",
    "~/Library/Containers/io.github.normalllll.booruflow/Data/Library/Caches/flutter_engine",
    "~/Library/Containers/io.github.normalllll.booruflow/Data/Library/Caches/io.github.normalllll.booruflow",
  ]

  caveats do
    <<~EOS
      Upstream signs BooruFlow ad-hoc: the bundle has no Developer ID and is
      not notarized. Gatekeeper blocks the first launch of a quarantined copy:

        "BooruFlow.app" cannot be opened because the developer cannot be verified.

      Clear the quarantine attribute before opening:

        xattr -dr com.apple.quarantine "#{appdir}/BooruFlow.app"

      The signature is self-consistent, so no re-signing is needed.

      `brew uninstall --cask --zap booruflow` removes application settings,
      credentials and cache. Downloaded images saved to your Downloads or
      custom folders remain intact.
    EOS
  end
end
