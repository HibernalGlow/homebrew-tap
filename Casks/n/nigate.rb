cask "nigate" do
  version "1.6.4"
  sha256 "b2ea3f8ec88cc60e3a662961bc113723221e097289e65cee52bb1f64b399dbd5"

  url "https://github.com/hoochanlon/Free-NTFS-for-Mac/releases/download/v#{version}/Nigate-#{version}.dmg"
  name "Nigate"
  desc "Mount and manage NTFS volumes with read-write support"
  homepage "https://hoochanlon.github.io/Free-NTFS-for-Mac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nigate.app"

  uninstall quit: "io.hoochanlon.github"

  # v1.6.4 is the Swift/SwiftUI rewrite: no Electron profile, no
  # electron-updater cache. Reading the tag's SettingsStore.swift, the app's
  # own state is a single `~/Library/Application Support/Nigate/settings.json`
  # (the directory is created on load, even before anything is saved); the
  # window frame goes into the preferences plist and the sandboxed FSKit
  # extension gets its own container. All three appeared after two launches
  # and quits; no Caches, HTTPStorages, Logs or savedState entry did. The
  # saved administrator password is a Keychain item (service
  # `io.hoochanlon.github`) and cannot be removed by `--zap`. The two
  # `free-ntfs-for-mac` entries are the Electron profile and updater cache
  # left behind by an upgrade from 1.4.5 (a `brew upgrade` does not run
  # `--zap`), so a later `brew uninstall --zap` still has to clean them up.
  zap trash: [
    "~/Library/Application Support/free-ntfs-for-mac",
    "~/Library/Application Support/Nigate",
    "~/Library/Caches/free-ntfs-for-mac-updater",
    "~/Library/Containers/io.hoochanlon.github.NigateFSKitExtension",
    "~/Library/Preferences/io.hoochanlon.github.plist",
  ]

  caveats do
    <<~EOS
      Upstream signs this bundle ad-hoc and does not notarize it, while
      Homebrew marks what it installs as quarantined, so macOS Gatekeeper
      blocks the first launch:

        "Nigate.app" is damaged and can't be opened.

      Clear the quarantine (or right-click the app in Finder and choose Open):

        xattr -dr com.apple.quarantine "#{appdir}/Nigate.app"

      The bundle itself is intact -- `codesign --verify --deep --strict`
      passes on upstream's copy, which now ships a Contents/_CodeSignature
      envelope. Unlike v1.4.5 this is NOT a broken signature: do not re-sign
      it. The DMG even ships `提示损坏？点我.command` doing the same `xattr -cr`.
      Repeat after every `brew upgrade --cask nigate`.

      This release is a native Swift/SwiftUI app and is arm64 only; upstream
      tells Intel Macs to stay on 1.4.5. The main binary declares `minos 14.0`
      and the bundled FSKit extension `minos 15.4`; the default MacFUSE +
      ntfs-3g backend works on Sonoma.

      The optional FSKit backend is configured outside the app bundle. Its
      extension is
        "#{appdir}/Nigate.app/Contents/Extensions/NigateFSKitExtension.appex"
      (module id `io.hoochanlon.github.NigateFSKitExtension`, macOS 15.4+).
      Check registration with:

        pluginkit -m -v -p com.apple.fskit.fsmodule -i io.hoochanlon.github.NigateFSKitExtension

      Enable it, if listed, under System Settings -> General -> Login Items &
      Extensions -> File System Extensions, or open that pane directly:

        open "x-apple.systempreferences:com.apple.ExtensionsPreferences?extensionPointIdentifier=com.apple.fskit.fsmodule"

      Then choose FSKit (Native) in Settings -> Mount Backend. The default is
      ntfs-3g (Compatibility), and a failed FSKit mount never silently falls
      back.

      This build cannot actually use FSKit. `fskit.mount` / `fskit.fsmodule`
      are restricted entitlements requiring an Apple-issued Developer ID, and
      upstream's build.sh omits them for ad-hoc signatures because taskgated
      would otherwise SIGKILL the app. The shipped bundle is ad-hoc signed
      with no Developer ID, so it will not appear in System Settings and
      `FSClient.installedExtensions` will not list it. `pluginkit -a` can
      still register the appex, which makes the app report "FSKit available"
      from its pluginkit fallback -- a false positive; mounts will fail. Keep
      Mount Backend on ntfs-3g. Only a Developer-ID-signed build with the
      FSKit entitlement enables this backend; the cask cannot repair it.

      NTFS write support does not come from this app. Its "install
      dependencies" button opens Terminal.app and runs a local script that
      does `brew install --cask macfuse` (or reinstalls it), taps
      `gromgit/homebrew-fuse`, and installs `ntfs-3g-mac` and `fswatch`:
      system-level changes needing an administrator password. The v1.4.5
      `curl | bash` Ninja Tools from a CDN and the "remove dependencies"
      button that deleted macFUSE are gone, but if macFUSE or ntfs-3g are
      already on this Mac for something else, read what that button does
      first. On Apple Silicon, loading the macFUSE driver additionally needs
      a Security Policy change in Recovery.

      The app also asks for your administrator password for mount, unmount,
      repair, rename, reset and format actions; "save password" defaults to
      on and stores it as a generic Keychain item under service
      `io.hoochanlon.github`. Neither `brew uninstall` nor `--zap` removes
      Keychain items. The in-app help offers `sudo spctl --master-disable` as
      a last resort -- that globally disables Gatekeeper and is unnecessary
      once the quarantine above is cleared.

      Automatic read-write is always on: an inserted NTFS volume is remounted
      read-write without a prompt. Closing the window only hides a menu-bar
      app; quit from the menu-bar icon or the title bar and confirm the
      dialog. "Auto start" registers a login item through SMAppService, which
      `brew uninstall` does not unregister -- turn it off in Settings first.
    EOS
  end
end
