cask "deploybar" do
  version "0.1.2"
  sha256 "e004bcf72d43a202110da4bd574c6ac65b340bd361fa20d8f22f2225cd2bd8cb"

  url "https://github.com/DabuSoft-pl/deploybar/releases/download/v#{version}/Deploybar-#{version}.dmg"
  name "Deploybar"
  desc "Menu bar view of GitHub Actions runs and Dokploy deploys from a Deploybar hub"
  homepage "https://github.com/DabuSoft-pl/deploybar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Deploybar.app"

  zap trash: [
    "~/Library/Caches/pl.dabusoft.deploybar",
    "~/Library/HTTPStorages/pl.dabusoft.deploybar",
    "~/Library/Preferences/pl.dabusoft.deploybar.plist",
  ]

  caveats <<~EOS
    Open Deploybar, then Settings: the hub URL and, behind Cloudflare Access, its service token.
  EOS
end
