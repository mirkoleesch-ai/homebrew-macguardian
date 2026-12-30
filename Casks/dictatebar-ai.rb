cask "dictatebar-ai" do
  version "1.4.0"
  sha256 "76aed73107af429d398ffca104b070ba850a25c6aca14866282a6aa2570ac9b5"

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
