cask "g9browseragent" do
  arch arm: "arm64", intel: "x64"

  version "3.12.0"
  sha256 arm:   "5254067118c1ba0b0e3267ad1481a0cdf9f07ee6ae598353ff4b0e00d093dab8",
         intel: "6552ec6307a07f73ad812ed4107ec0cada8543ef0c854ff9d8726beb28530eae"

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
