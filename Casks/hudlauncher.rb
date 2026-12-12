cask "hudlauncher" do
  version "1.8.1"
  sha256 "1a550e599ba5c44c781abc8a58958cfce2f35f22d7dddfcbefb1ca4efddc2e86"

  url "https://github.com/masiolabs/hudlauncher/releases/download/v#{version}/HUDLauncher.dmg"
  name "HUD Launcher"
  desc "Menu-bar launcher with a cheat sheet of your key bindings"
  homepage "https://hudlauncher.masiolabs.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "HUD Launcher.app"

  uninstall quit: "com.masiolabs.hudlauncher"

  zap trash: [
    "~/.hudlauncher.json",
    "~/.hudlauncher.json.bak",
    "~/.hudlauncher.log",
    "~/.hudlauncher.log.1",
  ]
end
