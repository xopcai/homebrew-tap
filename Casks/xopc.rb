cask "xopc" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "f842be850d1be2a5f235e960f46232ab7e3137f86d561897435a037276a9f571",
         intel: "45ff0277decd2f9d4ebf9b7420a6d6941ff59b85fe114d1a9f042754e70ac06c"

  url "https://github.com/xopcai/xopc/releases/download/v#{version}/xopc-#{version}-#{arch}.dmg"
  name "xopc"
  desc "Open-source, local-first AI agent for work and everyday life"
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
