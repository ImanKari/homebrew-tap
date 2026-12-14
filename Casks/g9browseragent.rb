cask "g9browseragent" do
  arch arm: "arm64", intel: "x64"

  version "3.16.0"
  sha256 arm:   "3ff3156631af869d98f4d9ae583bf42571ba471b81246ed898b00276fb02cbac",
         intel: "04fd45d713d566f394cb30bc55fec5ab549f819c17879be579f745c967e85438"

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
