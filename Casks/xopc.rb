cask "xopc" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "0eb25fcfba863ea373f0e8d25763f52f33c04b94f4beb301ce355fa44db32178",
         intel: "cc5c7e74948d41b4ac740d8d1bfacbaa108e99e4dc7ce9870c6b66f12fd224b1"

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
