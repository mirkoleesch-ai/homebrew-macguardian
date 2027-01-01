cask "macguardian-ai" do
  version "1.3.0"
  sha256 "db58d959165d5d3c1d097c3dcabafb4ea281d4588eb5041916aa36765b2d4480"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/v#{version}/MacGuardian-AI-#{version}-macOS-arm64.zip"
  name "MacGuardian AI"
  desc "Native Swift menu bar telemetry, 8-language AI optimizer, and live AI/MCP attack shield"
  homepage "https://macguardian.baseguard402.xyz/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "MacGuardian AI.app"


  zap trash: [
    "~/Library/Application Support/MacGuardianAI",
    "~/Library/Preferences/com.macguardian.ai.plist",
  ]
end
