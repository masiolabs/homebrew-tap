cask "hudlauncher" do
  version "1.7.0"
  sha256 "0c0c14051a79f9beddba0b85bd6aa2ff5b840cd7cfebcb19bc32964ebb444812"

  url "https://github.com/masiolabs/hudlauncher/releases/download/v#{version}/HUDLauncher.dmg"
  name "HUD Launcher"
  desc "Menu-bar launcher with a cheat sheet of your key bindings"
  homepage "https://github.com/masiolabs/hudlauncher"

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
