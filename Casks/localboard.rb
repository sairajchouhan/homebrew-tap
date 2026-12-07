cask "localboard" do
  arch arm: "aarch64"

  version "0.1.5"
  sha256 "3c7fc99a0e77a161adcbdc7c58e0f36f79a954dc20a6980cd5757e125394f5b8"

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
