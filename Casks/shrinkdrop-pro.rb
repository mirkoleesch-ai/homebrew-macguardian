cask "shrinkdrop-pro" do
  version "1.3.0"
  sha256 "300141817cc04753e7d24f68c7f414ccd8cc71b7932a032718b269e68e0534d4"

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
