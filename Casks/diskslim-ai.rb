cask "diskslim-ai" do
  version "1.2.2"
  sha256 "1ff12304860c2c363a40a02a03c316c863bd5c7a524d4e4e19eafa5a1a18d886"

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
