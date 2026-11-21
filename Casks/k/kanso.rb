cask "kanso" do
  version "0.10.6"
  sha256 "2db9b436dccd8e46b1e6f1ef86db2f606bfb17badb62e5cd9c006091bb08651a"

  url "https://github.com/iamngoni/kanso/releases/download/v#{version}/Kanso-#{version}-macos-arm64.dmg"
  name "Kanso"
  desc "Local-first Markdown notes app with wiki-links and end-to-end encrypted sync"
  homepage "https://kansoapp.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kanso.app"
  # The main executable is also the CLI: `kanso --help` lists capture, import,
  # mcp, serve, service, update, theme, icon-theme, plugin, api-key and sticky.
  # With no arguments it opens the GUI, the same way arcthumb's binary does.
  binary "#{appdir}/Kanso.app/Contents/MacOS/kanso", target: "kanso"

  uninstall quit: "app.kanso.Kanso"

  # A watched launch and clean quit under an isolated HOME creates only
  # ~/Library/Application Support/Kanso: config.json, kanso.db (the notes
  # themselves), its WAL and backups/, logs/ and control.sock. No Caches,
  # HTTPStorages, saved state or Containers entry appeared under that HOME --
  # the app is not sandboxed (entitlements carry only audio-input and
  # calendars) and keeps every setting and log in that one directory. It holds
  # user data, so it is deliberately excluded: `brew uninstall --zap` must
  # never delete a notes library.
  #
  # An isolated HOME cannot observe ~/Library/Preferences: cfprefsd writes to
  # the real user's domain regardless of $HOME. A launch on this machine did
  # create ~/Library/Preferences/app.kanso.Kanso.plist (only macOS's
  # NSAutoFillHeuristicControllerEnabled = false), so it is listed below.
  #
  # The other two paths are opt-in, created by `kanso service install` for the
  # headless local API (label app.kanso.serve, ~/Library/Logs/Kanso/serve.log).
  # They are app-generated configuration and logs, not notes. Both are taken
  # from the released binary's strings; neither appeared in the launch probe
  # because no service was installed.
  zap trash: [
    "~/Library/LaunchAgents/app.kanso.serve.plist",
    "~/Library/Logs/Kanso",
    "~/Library/Preferences/app.kanso.Kanso.plist",
  ]

  caveats do
    <<~EOS
      The bundle carries a Developer ID signature and a stapled Apple
      notarization ticket, so it opens without any Gatekeeper workaround.

      Only Apple silicon builds are published for macOS; there is no Intel
      artifact. `LSMinimumSystemVersion` is 13.0, so :ventura is both the real
      floor and the one Homebrew's minimum-OS audit derives.

      Kanso updates itself in place: a fresh config.json has
      `updates.autoInstall = true`, and Settings > Updates can turn it off.
      After the app has installed an update on its own, run
      `brew upgrade --cask kanso` to realign Homebrew's metadata, or leave
      auto-install off and upgrade through Homebrew.

      All notes, backups, settings and the library key live in
      ~/Library/Application Support/Kanso (or $KANSO_DATA_DIR). That directory
      is deliberately not in `zap`, so `brew uninstall --zap --cask kanso`
      keeps your notes. To erase the library for good, quit Kanso and remove
      it by hand:

        rm -rf "$HOME/Library/Application Support/Kanso"

      `kanso service install` adds a login agent for the headless local API.
      Undo it before uninstalling with `kanso service uninstall`; `--zap`
      clears that agent, its log and the app's preference domain -- never the
      notes library.
    EOS
  end
end
