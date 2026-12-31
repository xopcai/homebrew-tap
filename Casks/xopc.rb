cask "xopc" do
  arch arm: "arm64", intel: "x64"

  version "0.0.617"
  sha256 arm:   "cb484d577772fa262d567afbac286e0d159d1fc75e95a0e6f2d5f78f6461787e",
         intel: "df5d4557c1084fda0dabd0da6f7675b4972bac9d0b5de68a1cf50e3f37b652f8"

  url "https://github.com/xopcai/xopc/releases/download/v#{version}/xopc-#{version}-#{arch}.dmg"
  name "xopc"
  desc "Open-source, local-first personal AI agent for work and everyday life"
  homepage "https://xopc.ai/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :ventura

  app "xopc.app"

  zap trash: [
    "~/Library/Application Support/xopc",
    "~/Library/Caches/ai.xopc.xopc",
    "~/Library/Caches/ai.xopc.xopc.ShipIt",
    "~/Library/Logs/xopc",
    "~/Library/Preferences/ai.xopc.xopc.plist",
    "~/Library/Saved Application State/ai.xopc.xopc.savedState",
  ]
end
