cask "macguardian-ai" do
  version "1.2.5"
  sha256 "410690e79be9c6257b9b5e3fe3ef47781b0053aa35a4ed62289f66123557d4ff"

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
