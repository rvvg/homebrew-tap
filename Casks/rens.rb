cask "rens" do
  version "0.2.7"
  sha256 "94aa28d6d9f54a3d257b817f745e046145fec85fda43e62be7d70a873a7d70d0"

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
