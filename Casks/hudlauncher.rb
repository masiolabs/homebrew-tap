cask "hudlauncher" do
  version "1.8.0"
  sha256 "1a834355a454ce25098fe8e6ff6f7d15c3b11d0a02dc350bb17f6ee531c3905a"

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
