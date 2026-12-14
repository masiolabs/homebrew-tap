cask "hudlauncher" do
  version "1.9.0"
  sha256 "026415ccb10d71ae14b28bc27869eecfccd768bcbef785516d8ec4b47f4ce9d6"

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
