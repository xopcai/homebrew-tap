cask "xopc" do
  arch arm: "arm64", intel: "x64"

  version "0.0.615"
  sha256 arm:   "52e9b2bf0bdc94937a65b1a99e94c24a3d83e5acabd78305e631aee49f90a192",
         intel: "5f3fdb121ed33fa168a447658c7e4b1b5783ac03fd52318e4a0b16c5bab44ad5"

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
