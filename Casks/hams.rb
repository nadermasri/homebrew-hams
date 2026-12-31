cask "hams" do
  version "0.2.6"
  sha256 "3191247da0ddaa2fa05f189b2ec9125d3683350c61361a4426ad7f88a1597c1e"

  url "https://github.com/nadermasri/hams/releases/download/v#{version}/Hams-#{version}.zip"
  name "Hams"
  desc "AI note-taker for classes and calls, with interview practice"
  homepage "https://github.com/nadermasri/hams"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Hams.app"

  uninstall quit: "app.hams.mac"

  zap trash: [
    "~/Library/Application Support/Hams",
    "~/Library/Caches/app.hams.mac",
    "~/Library/HTTPStorages/app.hams.mac",
    "~/Library/LaunchAgents/app.hams.mac.login.plist",
    "~/Library/Preferences/app.hams.mac.plist",
  ]
end
