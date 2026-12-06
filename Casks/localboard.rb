cask "localboard" do
  arch arm: "aarch64"

  version "0.1.3"
  sha256 "f023b05937de1c2b2311d57f516bfc2d71baa1ad5453555699290bd91ba5d445"

  url "https://github.com/sairajchouhan/better-jira/releases/download/v#{version}/Localboard_#{version}_#{arch}.dmg"
  name "Localboard"
  desc "Fast, Linear-inspired local UI for Jira Cloud Kanban boards"
  homepage "https://github.com/sairajchouhan/better-jira"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Localboard.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Localboard.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Localboard",
    "~/Library/Caches/Localboard",
    "~/Library/Preferences/dev.localboard.desktop.plist",
  ]
end
