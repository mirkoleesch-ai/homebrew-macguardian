cask "dictatebar-ai" do
  version "1.4.0"
  sha256 "2ffcaa2697cee44398b750720a32135cdee35a14cc815d9cd94a1152851e8cc1"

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
