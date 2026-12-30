cask "macguardian-ai" do
  version "1.2.5"
  sha256 "bcb06205803930316f96f6462cb683a6afaa8336ec28e803e0317238b1bc4808"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/v#{version}/MacGuardian-AI-#{version}-macOS-arm64.zip"
  name "MacGuardian AI"
  desc "Native Swift menu bar telemetry, 8-language AI optimizer, and live AI/MCP attack shield"
  homepage "https://macguardian.baseguard402.xyz/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "MacGuardian AI.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MacGuardian AI.app"]
  end

  zap trash: [
    "~/Library/Application Support/MacGuardianAI",
    "~/Library/Preferences/com.macguardian.ai.plist",
  ]
end
