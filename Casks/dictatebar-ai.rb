cask "dictatebar-ai" do
  version "1.4.0"
  sha256 "4ae15f2dcbdf2c9163841e7f2366909f808e6ab30840c6dad1f6bbabe6139b25"

  url "https://macguardian.baseguard402.xyz/dictatebar/DictateBar-AI-#{version}-macOS-arm64.zip"
  name "DictateBar AI"
  desc "Dynamic-Island-Notch AI voice dictation & translation in 13 languages for macOS"
  homepage "https://macguardian.baseguard402.xyz/dictatebar"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "DictateBar AI.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/DictateBar AI.app"]
  end

  zap trash: [
    "~/Library/Application Support/DictateBarAI",
    "~/Library/Preferences/com.mirkoleesch.dictatebar.ai.plist",
  ]
end
