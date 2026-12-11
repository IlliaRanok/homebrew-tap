cask "wisp" do
  version "1.0.0"
  sha256 "8eb2506e8a7f34edf1abf372dd82a792beb82b335155897d0c19e1f55117c8a7"

  url "https://github.com/IlliaRanok/wisp/releases/download/v#{version}/Wisp.dmg"
  name "Wisp"
  desc "Small RAM-only plain-text scratchpad for macOS"
  homepage "https://github.com/IlliaRanok/wisp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Wisp.app"

  zap trash: [
    "~/Library/Containers/app.wisp.macos",
    "~/Library/Preferences/app.wisp.macos.plist",
  ]
end
