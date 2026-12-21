cask "hams" do
  version "0.2.2"
  sha256 "834a4ad52da09d96dec48a2791fe384c013f3b6427f94aa7de132a46c86ac94e"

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
    "~/Library/Preferences/app.hams.mac.plist",
  ]
end
