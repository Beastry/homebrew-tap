cask "stow" do
  version "0.1.19"
  sha256 "77c74e0b83ab05a004c98f065c994b1b7250091219c190d6870968e52e42a0b6"

  url "https://github.com/Beastry/stow/releases/download/v#{version}/Stow-#{version}.dmg"
  name "Stow"
  desc "Archive utility to browse, preview, extract and pack 30+ formats"
  homepage "https://beastry.github.io/stow/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Stow updates itself with Sparkle (#35), so `brew upgrade` leaves it to the app.
  auto_updates true
  depends_on macos: :tahoe

  app "Stow.app"

  # The menu-bar Tray agent (#393) runs from inside Stow.app while Stow itself is quit.
  uninstall quit: [
    "app.stow.Stow",
    "app.stow.Stow.TrayAgent",
  ]

  zap trash: [
    "~/Library/Application Scripts/app.stow.Stow",
    "~/Library/Application Scripts/app.stow.Stow.Engine",
    "~/Library/Application Scripts/app.stow.Stow.FinderSync",
    "~/Library/Application Scripts/app.stow.Stow.QuickLook",
    "~/Library/Application Scripts/app.stow.Stow.TrayAgent",
    "~/Library/Containers/app.stow.Stow",
    "~/Library/Containers/app.stow.Stow.Engine",
    "~/Library/Containers/app.stow.Stow.FinderSync",
    "~/Library/Containers/app.stow.Stow.QuickLook",
    "~/Library/Containers/app.stow.Stow.TrayAgent",
    "~/Library/Group Containers/YNQ2233752.app.stow.Stow",
  ]
end
