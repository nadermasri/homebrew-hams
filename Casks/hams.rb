cask "hams" do
  version "0.2.1"
  sha256 "a3480619c3e781b7ecad0e52d2857d2ea5efe5308658412aa8bbc499bfb86f92"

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
