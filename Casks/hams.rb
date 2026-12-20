cask "hams" do
  version "0.2.0"
  sha256 "ba05d9ef1698b3dac3410c2f0e98c01648ad0f444f696c202807d311d9115b6e"

  url "https://github.com/nadermasri/hams/releases/download/v#{version}/Hams-#{version}.zip"
  name "Hams"
  desc "AI note-taker for classes and calls, with a discreet interview copilot"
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
    "~/Library/Preferences/app.hams.mac.plist",
  ]
end
