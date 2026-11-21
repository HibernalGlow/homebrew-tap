cask "pilinara" do
  # Upstream tags are not machine-readable here (2.1.6.1 -> asset 2.1.6+6077,
  # 2.0.9.1-Mydeimos -> asset 2.0.9+5404), so `version` tracks the asset name
  # and the tag is its base. A suffixed tag will need a manual URL fix.
  version "2.2.0+6231"
  sha256 "7a8f4d23451ce6fb5f1cc355163670cc0f22738f39ad5f016e00428b39ef49ba"

  url "https://github.com/Starfallan/PiliNara/releases/download/#{version.split("+").first}/PiliNara_macos_#{version}.dmg"
  name "PiliNara"
  desc "Third-party Bilibili client forked from PiliPlus"
  homepage "https://github.com/Starfallan/PiliNara"

  livecheck do
    url "https://api.github.com/repos/Starfallan/PiliNara/releases/latest"
    strategy :json do |json|
      asset = json["assets"].find { |item| item["name"].start_with?("PiliNara_macos_") }
      asset["name"][/macos_(\d+(?:\.\d+)+\+\d+)\.dmg/i, 1] if asset
    end
  end

  depends_on macos: :monterey

  app "PiliNara.app"

  # Sandboxed (com.apple.security.app-sandbox), so state lands in the container
  # keyed by the Flutter placeholder bundle id. The container root is
  # deliberately not listed: its Data/ directory contains symlinks to the real
  # user Desktop, Documents, Downloads, Movies, Music and Pictures.
  #
  # Measured across a launch and clean quit of 2.2.0:
  # - Application Support/com.example.pilinara/hive holds the Hive stores
  #   (settings, account, historyword, watchprogress, ...).
  # - Application Support/com.example.pilinara/download is where offline videos
  #   go (`lib/utils/path_utils.dart:12-23`), so it is user content and stays.
  # - Caches holds flutter_engine shaders and com.example.pilinara images.
  # - Documents/.pili_logs.json is the log file (`lib/services/logger.dart:57`).
  zap trash: [
    "~/Library/Application Scripts/com.example.pilinara",
    "~/Library/Containers/com.example.pilinara/Data/Documents/.pili_logs.json",
    "~/Library/Containers/com.example.pilinara/Data/Library/Application Support/com.example.pilinara/hive",
    "~/Library/Containers/com.example.pilinara/Data/Library/Caches/com.example.pilinara",
    "~/Library/Containers/com.example.pilinara/Data/Library/Caches/flutter_engine",
  ]

  caveats do
    <<~EOS
      Upstream signs PiliNara ad-hoc: the bundle has no Developer ID and is
      not notarized. Gatekeeper blocks the first launch of a quarantined copy.
      Clear the quarantine attribute before opening:

        xattr -dr com.apple.quarantine "#{appdir}/PiliNara.app"

      The signature is self-consistent, so no re-signing is needed. Repeat the
      command after each `brew upgrade --cask pilinara`.

      `brew uninstall --cask --zap pilinara` removes settings, watch history,
      caches and logs. Offline videos under Application Support/com.example.pilinara/download
      and any custom download folder are left intact.
    EOS
  end
end
