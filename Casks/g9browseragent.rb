cask "g9browseragent" do
  arch arm: "arm64", intel: "x64"

  version "3.12.1"
  sha256 arm:   "3c2b2fab09b33a0121bd583ec2df21bc83303d4b442050cc3e5ad617c9f54e87",
         intel: "f4012c288fadf8537d5f65d081c033ce2f3bade8dcf7938e712a44faf25b4e62"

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
