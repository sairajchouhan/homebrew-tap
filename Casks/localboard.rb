cask "localboard" do
  arch arm: "aarch64"

  version "0.1.6"
  sha256 "1937c142fd14bc16b2544a509d5122e4fdbc914aa9e3e169e0c84410feeef340"

  url "https://github.com/sairajchouhan/LocalBoard/releases/download/v#{version}/LocalBoard_#{version}_#{arch}.dmg"
  name "LocalBoard"
  desc "Fast, Linear-inspired local UI for Jira Cloud Kanban boards"
  homepage "https://github.com/sairajchouhan/LocalBoard"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "LocalBoard.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/LocalBoard.app"]
  end

  zap trash: [
    "~/Library/Application Support/LocalBoard",
    "~/Library/Caches/LocalBoard",
    "~/Library/Preferences/app.localboard.desktop.plist",
    "~/Library/Preferences/dev.localboard.desktop.plist",
  ]
end
