cask "macguardian-ai" do
  version "1.1.1"
  sha256 "7c117d355e1e4f6a8ba6dca5c324921fac03a64a22f0e83e921160269edc34f6"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/v#{version}/MacGuardian-AI-#{version}-macOS-arm64.zip"
  name "MacGuardian AI"
  desc "Native Swift menu bar telemetry, self-learning optimizer, and live AI/MCP attack shield"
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
