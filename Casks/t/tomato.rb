cask "tomato" do
  version "2.0.1"
  sha256 "4c2835ed297258cfc2001312e8504e3d0425a62b9a9dceef1b58fe0e70382768"

  url "https://github.com/nsh07/Tomato/releases/download/v#{version}/tomato-v#{version}-arm64.dmg"
  name "Tomato"
  desc "Minimalist data-oriented Pomodoro timer"
  homepage "https://github.com/nsh07/Tomato"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Tomato.app"

  # Measured after launching and quitting 2.0.1: the Room database is the
  # only file the app creates (no Preferences / Caches / HTTPStorages).
  zap trash: "~/Library/Application Support/org.nsh07.pomodoro"

  caveats do
    <<~EOS
      Upstream signs Tomato ad-hoc: the bundle has no Developer ID and is not
      notarized. Its own signature is self-consistent, but Gatekeeper still
      refuses the first launch of a quarantined download. Clear the quarantine
      attribute before opening:

        xattr -dr com.apple.quarantine "#{appdir}/Tomato.app"

      Upgrades fetch a fresh quarantined copy, so repeat this after each
      `brew upgrade --cask tomato`.
    EOS
  end
end
