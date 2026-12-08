cask "oci-cloudshell-desktop" do
  version "0.1.0"
  sha256 "1131fe106efcbf5140153de73c60752ac198e419347047e1b03a6695d267bd1f"

  url "https://github.com/Soooda/homebrew-tap/releases/download/v#{version}/oci-cloudshell-desktop-#{version}-arm64.dmg"
  name "OCI Cloudshell Desktop"
  desc "Unofficial desktop wrapper for OCI Cloud Shell"
  homepage "https://github.com/Soooda/oci-cloudshell-desktop"

  depends_on arch: :arm64
  depends_on cask: "font-hack-nerd-font"
  depends_on macos: :monterey

  app "OCI Cloudshell Desktop.app"

  zap trash: [
    "~/Library/Application Support/OCI Cloudshell Desktop",
    "~/Library/Caches/com.oci-cloudshell.desktop",
    "~/Library/Preferences/com.oci-cloudshell.desktop.plist",
  ]

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. If macOS blocks it,
    open it manually once from the Applications folder.
  EOS
end
