cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.10"
  sha256 arm:   "6b81683e3fc971973ff43f2eea7657e57879331aa9c570b40acc1acba1ce6158",
         intel: "5656baf54382227e94be6743a64cef9ff3a50dbe235473faa89ee01e07325d4d"

  url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-macos-#{arch}.zip"
  name "Quiet.md"
  desc "Fast local-first notes editor with a native rich-text engine"
  homepage "https://quiet.md/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "quiet.md.app"

  uninstall quit: "com.s1dashu.quietmd"

  # A watched launch and clean quit under an isolated HOME creates exactly two
  # things: ~/Documents/Quiet.md (the whole library -- notes as DocxXML files,
  # assets/, settings.json, preferences.json, index.json) and
  # ~/Library/Logs/quiet.md/quiet-md.log. No Caches, HTTPStorages, saved state
  # or Containers entry appeared under that HOME, and the app is not
  # sandboxed. The documents folder is user content, so it is deliberately
  # excluded: `brew uninstall --zap` must never delete anyone's notes.
  #
  # An isolated HOME cannot observe ~/Library/Preferences -- cfprefsd writes
  # to the real user's domain regardless of $HOME. A launch on this machine
  # created ~/Library/Preferences/com.s1dashu.quietmd.plist (only macOS's
  # NSAutoFillHeuristicControllerEnabled = false), hence the two zap entries.
  zap trash: [
    "~/Library/Logs/quiet.md",
    "~/Library/Preferences/com.s1dashu.quietmd.plist",
  ]

  caveats do
    <<~EOS
      Releases are Developer ID signed and notarized by Apple, so the installed
      app opens without any Gatekeeper workaround.

      Upstream's ZIP carries `._*` AppleDouble metadata entries. Homebrew's
      cask extractor uses `ditto` (`merge_xattrs`), which folds them back into
      extended attributes and leaves a clean, correctly signed bundle. Unzipping
      the same archive with Info-ZIP `unzip` instead leaves those files inside
      the app and `codesign --verify --deep --strict` fails with "a sealed
      resource is missing or invalid" -- use Finder / Archive Utility or
      `ditto -x -k` for a manual install.

      Quiet.md updates itself in place: a fresh preferences.json has
      `auto_update: true`, and the updater verifies a minisign signature,
      unpacks the new bundle with `ditto`, checks it with `codesign`, swaps the
      app and restarts. It only works when the app is in /Applications, which is
      where this cask puts it. After the app has updated itself, run
      `brew upgrade --cask quiet-md` to realign Homebrew's metadata, or turn
      off "Check for updates automatically" in Settings > General.

      Your notes live in ~/Documents/Quiet.md (or $QUIET_MD_HOME). That folder
      is deliberately not in `zap`, so `brew uninstall --zap --cask quiet-md`
      keeps your notes. To erase the library for good, quit Quiet.md and remove
      it by hand:

        rm -rf "$HOME/Documents/Quiet.md"
    EOS
  end
end
