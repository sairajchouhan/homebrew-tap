cask "localboard" do
  arch arm: "aarch64"

  version "0.1.8"
  sha256 "8cf5788654dbf0e50ee6d434bf8df891e87f4118e072250a67e799c79074e13b"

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
