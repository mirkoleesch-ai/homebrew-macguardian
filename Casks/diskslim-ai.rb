cask "diskslim-ai" do
  version "1.2.4"
  sha256 "4dd84a5788cf73d0eb6b2e05ac967c41d255efc860d5d1ea4ba9720efd79a8a1"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/diskslim-v#{version}/DiskSlim-AI-#{version}-macOS-arm64.zip"
  name "DiskSlim AI"
  desc "Apple Silicon storage cleaner, per-project Xcode & Ollama diet, MacGuardian USB co-pilot & file recovery"
  homepage "https://macguardian.baseguard402.xyz/diskslim"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "DiskSlim AI.app"

  zap trash: [
    "~/Library/Application Support/DiskSlimAI",
    "~/Library/Preferences/com.diskslim.ai.plist",
  ]
end
