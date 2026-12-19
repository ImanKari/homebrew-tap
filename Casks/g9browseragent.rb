cask "g9browseragent" do
  arch arm: "arm64", intel: "x64"

  version "3.16.1"
  sha256 arm:   "cdf7de4e36b64a77f6fdce4d9949ef75f0b6231211d7381ba2357921095bffc5",
         intel: "c4c80b7c6d51a9bbd599898559558cad2105222fa5d46d7f235aab84a6f70feb"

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
