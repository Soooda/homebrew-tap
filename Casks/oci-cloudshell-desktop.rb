cask "oci-cloudshell-desktop" do
  version "0.2.0"
  sha256 "24166ef581f8f88188dea1fd80a3ade8cdf06bac4a4eea9dd63febc7991b6909"

  url "https://github.com/Soooda/homebrew-tap/releases/download/v#{version}/oci-cloudshell-desktop-#{version}-arm64.dmg"
  name "OCI Cloudshell Desktop"
  desc "Unofficial desktop wrapper for OCI Cloud Shell"
  homepage "https://github.com/Soooda/homebrew-tap"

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
