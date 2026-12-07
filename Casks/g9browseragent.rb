cask "g9browseragent" do
  arch arm: "arm64", intel: "x64"

  version "3.14.0"
  sha256 arm:   "b76b3e585341261a1649fc96f5509110d694ca76083b63c86457dfc505589866",
         intel: "cdaa79df9c8b3ef61897467fec4b4187dda8915d847c17ff64f1c78de2b4d4d2"

  url "https://github.com/ImanKari/G9BrowserAgent/releases/download/v#{version}/G9BrowserAgent-#{version}-mac-#{arch}.dmg"
  name "G9BrowserAgent"
  desc "Local browser testing and debugging for AI agents (MCP)"
  homepage "https://github.com/ImanKari/G9BrowserAgent"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "G9BrowserAgent.app"

  zap trash: [
    "~/.g9browseragent",
    "~/Library/Application Support/G9BrowserAgent",
    "~/Library/Logs/G9BrowserAgent",
    "~/Library/Preferences/com.g9.browseragent.plist",
  ]

  caveats <<~EOS
    G9BrowserAgent is not notarized yet. If macOS refuses to open it, run once:
      xattr -dr com.apple.quarantine /Applications/G9BrowserAgent.app
    The app updates itself; brew upgrade is not needed.
  EOS
end
