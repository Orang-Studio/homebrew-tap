cask "oranglauncher" do
  arch arm: "arm64", intel: "x64"

  version "10.1.0"
  sha256 arm:   "ba81a07624710e602a799b3d16cf8e86c5dc63cd7b9d48d00a7262238f513627",
         intel: "a185c958652e8a7e7490bfd3f6b0e19a24f7095d60f602d73ec074063aa636b8"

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
