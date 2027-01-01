cask "dictatebar-ai" do
  version "1.4.1"
  sha256 "d0ebc940f9b29b0693903c49e7cfef9711f8c596faff5ddf3c90c66ee018536a"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/dictatebar-v#{version}/DictateBar-AI-#{version}-macOS-arm64.zip"
  name "DictateBar AI"
  desc "Dynamic-Island-Notch AI voice dictation & translation in 13 languages for macOS"
  homepage "https://macguardian.baseguard402.xyz/dictatebar"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "DictateBar AI.app"

  zap trash: [
    "~/Library/Application Support/DictateBarAI",
    "~/Library/Preferences/com.mirkoleesch.dictatebar.ai.plist",
  ]
end
