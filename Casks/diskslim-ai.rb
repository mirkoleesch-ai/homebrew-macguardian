cask "diskslim-ai" do
  version "1.2.1"
  sha256 "72c25114a9960bdb10cc3322a383fd1dea8405ba83ed3e0fa84226bcead95719"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/diskslim-v#{version}/DiskSlim-AI-#{version}-macOS-arm64.zip"
  name "DiskSlim AI"
  desc "Apple Silicon storage cleaner, AI model diet, MacGuardian USB co-pilot & file recovery"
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
