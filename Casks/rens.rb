cask "rens" do
  version "0.2.5"
  sha256 "0a2242459b9a17b91efe616f53aaa5dc7b91cee2eba782b23c9a7e16c114debc"

  url "https://github.com/rvvg/rens/releases/download/v#{version}/Rens-#{version}-macos-arm64.dmg"
  name "Rens"
  desc "Desktop client for managing Kubernetes clusters"
  homepage "https://github.com/rvvg/rens"

  depends_on arch: :arm64
  depends_on :macos

  app "Rens.app"

  zap launchctl: "dev.rens.app",
      trash:     [
        "~/Library/Application Support/Rens",
        "~/Library/LaunchAgents/dev.rens.app.plist",
        "~/Library/Preferences/dev.rens.app.plist",
      ]
end
