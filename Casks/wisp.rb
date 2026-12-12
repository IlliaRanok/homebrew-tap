cask "wisp" do
  version "1.1.2"
  sha256 "908d7876669d6efae36b258686608c9107fa55e5f5f811bc8ed122e851afd636"

  url "https://github.com/IlliaRanok/wisp/releases/download/v#{version}/Wisp.dmg"
  name "Wisp"
  desc "Small RAM-only plain-text scratchpad for macOS"
  homepage "https://github.com/IlliaRanok/wisp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Wisp.app"

  zap trash: [
    "~/Library/Containers/app.wisp.macos",
    "~/Library/Preferences/app.wisp.macos.plist",
  ]
end
