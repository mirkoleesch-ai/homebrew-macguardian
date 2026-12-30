cask "diskslim-ai" do
  version "1.2.2"
  sha256 "f07362720028f1636e2879d33d50e3c49f0937fabfdc8dbd0314f2541532599c"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/diskslim-v#{version}/DiskSlim-AI-#{version}-macOS-arm64.zip"
  name "DiskSlim AI"
  desc "Apple Silicon storage cleaner, per-project Xcode & Ollama diet, MacGuardian USB co-pilot & file recovery"
  homepage "https://macguardian.baseguard402.xyz/diskslim"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "DiskSlim AI.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/DiskSlim AI.app"]
  end

  zap trash: [
    "~/Library/Application Support/DiskSlimAI",
    "~/Library/Preferences/com.diskslim.ai.plist",
  ]
end
