cask "localboard" do
  arch arm: "aarch64"

  version "0.1.4"
  sha256 "7c482a5391783eb427e933c4e50360d3abc73373e0995d3bced5d01cf28a53d1"

  url "https://github.com/sairajchouhan/LocalBoard/releases/download/v#{version}/LocalBoard_#{version}_#{arch}.dmg"
  name "LocalBoard"
  desc "Fast, Linear-inspired local UI for Jira Cloud Kanban boards"
  homepage "https://github.com/sairajchouhan/LocalBoard"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "LocalBoard.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/LocalBoard.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/LocalBoard",
    "~/Library/Caches/LocalBoard",
    "~/Library/Preferences/app.localboard.desktop.plist",
    "~/Library/Preferences/dev.localboard.desktop.plist",
  ]
end
