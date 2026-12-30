cask "shrinkdrop-pro" do
  version "1.3.0"
  sha256 "e3ecad44ab3507c91ed2675ac38eaff470e244ca70cd4af3bd47ee04e2569dac"

  url "https://macguardian.baseguard402.xyz/shrinkdrop/ShrinkDrop-Pro-#{version}-macOS-arm64.zip"
  name "ShrinkDrop Pro"
  desc "100% offline Dynamic-Notch PDF, image & video compressor with GPS/EXIF stripper"
  homepage "https://macguardian.baseguard402.xyz/shrinkdrop"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ShrinkDrop Pro.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/ShrinkDrop Pro.app"]
  end

  zap trash: [
    "~/Library/Application Support/ShrinkDropPro",
    "~/Library/Preferences/com.mirkoleesch.shrinkdrop.pro.plist",
  ]
end
