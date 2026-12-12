cask "wisp" do
  version "1.1.1"
  sha256 "bd63e41a920d8970268e1e2f74333ed39352f22121a1a5914b05206524560851"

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
