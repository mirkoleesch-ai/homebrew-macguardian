cask "macguardian-ai" do
  version "1.2.5"
  sha256 "bed078e317964cc9f4c2a0cc5c8c71242cc2b72b9b59970996283de5fba1aa88"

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
