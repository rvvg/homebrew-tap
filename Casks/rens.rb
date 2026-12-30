cask "rens" do
  version "0.2.6"
  sha256 "c9477ce23b19e053c766882b57c0d241c8ad4cc693e6b4820c76cb584be3060e"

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
