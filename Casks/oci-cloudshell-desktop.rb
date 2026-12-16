cask "oci-cloudshell-desktop" do
  version "0.2.1"
  sha256 "748cc0aa54144bb7367e4c9315acef868f1fe1d70afac429532a62482f6050b5"

  url "https://github.com/Soooda/oci-cloudshell-desktop/releases/download/v#{version}/oci-cloudshell-desktop-#{version}-arm64.dmg"
  name "OCI Cloudshell Desktop"
  desc "Unofficial desktop wrapper for OCI Cloud Shell"
  homepage "https://github.com/Soooda/oci-cloudshell-desktop"

  depends_on arch: :arm64
  depends_on cask: "font-hack-nerd-font"
  depends_on macos: :ventura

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
