# Homebrew cask for Ccdad.app, the macOS menu-bar app and widget, which
# carries its own ccdad. render-cask.sh fills in the version and the dmg's
# digest; the result is Casks/ccdad.rb in the project's Homebrew tap.
cask "ccdad" do
  version "0.32.0"
  sha256 "14fbf2b21fb983b70584b5983a44323f65dce5ba38df069a016a89f3fc37ebfc"

  url "https://github.com/team-mintc/ccdaddy/releases/download/v#{version}/Ccdad-#{version}.dmg"
  name "Ccdad"
  desc "Claude Code and Codex account switcher with a menu-bar app and widget"
  homepage "https://github.com/team-mintc/ccdaddy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Ccdad.app"
  binary "#{appdir}/Ccdad.app/Contents/MacOS/ccdad"

  caveats <<~EOS
    Ccdad.app updates through Homebrew; `ccdad update` leaves this copy alone.

    `brew uninstall --cask ccdad` removes the app and its ccdad. Your accounts
    and stored logins stay in ~/.ccdad: run `ccdad uninstall` first to stop the
    daemon and delete them as well.
  EOS
end
