cask "stow" do
  version "0.1.24"
  sha256 "c3f6bba4556c5fda7f57f665d15e48a8f885d3a2ebef45e694e41c673188d41b"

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

  # Stow 0.1.16–0.1.19 kept the Tray in a menu-bar helper that ran on after Stow quit (#393).
  # Stow no longer has it (#440), but one an update left running, and its containers, may remain.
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
