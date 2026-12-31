cask "diskslim-ai" do
  version "1.2.3"
  sha256 "816e44127f8aebc8cc5abd50b670c27ff680c198d51780d9358bf35e416f28a7"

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
