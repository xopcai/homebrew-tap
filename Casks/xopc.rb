cask "xopc" do
  arch arm: "arm64", intel: "x64"

  version "0.0.614"
  sha256 arm:   "a83e9fb8470c38b21e4c0807386c3b544144a701dbd66b4c2236c340613a298c",
         intel: "9a2e0ad09d5fb515cd16e075e99b73ab82600a8c9522e8721fe14951c2cab547"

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
