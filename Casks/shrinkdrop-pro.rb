cask "shrinkdrop-pro" do
  version "1.3.1"
  sha256 "bad6b865cf907441640a86e4a61436742f3646eacf64605fe9915b2b74aefa4f"

  url "https://github.com/mirkoleesch-ai/homebrew-macguardian/releases/download/shrinkdrop-v#{version}/ShrinkDrop-Pro-#{version}-macOS-arm64.zip"
  name "ShrinkDrop Pro"
  desc "100% offline Dynamic-Notch PDF, image & video compressor with GPS/EXIF stripper"
  homepage "https://macguardian.baseguard402.xyz/shrinkdrop"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ShrinkDrop Pro.app"

  zap trash: [
    "~/Library/Application Support/ShrinkDropPro",
    "~/Library/Preferences/com.mirkoleesch.shrinkdrop.pro.plist",
  ]
end
