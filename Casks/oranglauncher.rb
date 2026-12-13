cask "oranglauncher" do
  arch arm: "arm64", intel: "x64"

  version "10.0.0"
  sha256 arm:   "cbc453cdf101d1aa88224a934d6940dfa23487ee3cc0c9f7fae6aff557feb9be",
         intel: "aa19e17821731033da0e39b017f1390451829d8e1a440ff95d25b2d0e2a7e936"

  url "https://github.com/Orang-Studio/OrangLaunch/releases/download/#{version}/OrangLauncher-#{version}-#{arch}.dmg"
  name "OrangLauncher"
  desc "Modular Minecraft launcher with modpack and profile management"
  homepage "https://github.com/Orang-Studio/OrangLaunch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "OrangLauncher.app"

  zap trash: "~/Library/Application Support/OrangStudio/OrangLauncher"
end
