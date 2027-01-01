cask "dictatebar-ai" do
  version "1.4.3"
  sha256 "1d62d47633cd4ff316493d7badbe12deed271a816304b2f6e89336a031ccb05b"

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
