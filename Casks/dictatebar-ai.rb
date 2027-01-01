cask "dictatebar-ai" do
  version "1.4.2"
  sha256 "9ffaf9ac09bebe8bf9761d45b34dcaad1250b252460aa562c860546197de3621"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/dictatebar-v#{version}/DictateBar-AI-#{version}-macOS-arm64.zip"
  name "DictateBar AI"
  desc "Menu bar voice dictation in 13 languages with text clean-up"
  homepage "https://macguardian.baseguard402.xyz/dictatebar"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "DictateBar AI.app"

  zap trash: [
    "~/Library/Application Support/DictateBarAI",
    "~/Library/Preferences/com.mirkoleesch.dictatebar.ai.plist",
  ]
end
