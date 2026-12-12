cask "wisp" do
  version "1.1.0"
  sha256 "bd78c4c1e95bc036792d3e2d8f5e86d0790e34bacc079fac3192ee9c6d41c373"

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
