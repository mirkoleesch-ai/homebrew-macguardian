cask "shrinkdrop-pro" do
  version "1.3.0"
  sha256 "ce29f15efbbd7e3959684b389dd8ceecc4a63eedd9b51b61a9fc39ce20b0a32c"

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
