cask "xopc" do
  arch arm: "arm64", intel: "x64"

  version "0.0.612"
  sha256 arm:   "1b02a74cac9a99178cd2cb78c9d702d442fc95d9051416e6673c743ba19decf7",
         intel: "f0bdde7ae386b958e98b3ecee92dec3ce10975861349d2df63dbeeaae9ae04fa"

  url "https://github.com/xopcai/xopc/releases/download/v#{version}/xopc-#{version}-#{arch}.dmg",
      verified: "github.com/xopcai/xopc/"
  name "xopc"
  desc "Open-source, local-first personal AI agent for work and everyday life"
  homepage "https://xopc.ai/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: ">= :ventura"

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
