cask "hams" do
  version "0.2.3"
  sha256 "d77ba74c2743e70e0544c5fca99f8f1ea286d85ee10351bd39a74209ed7eb54b"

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
