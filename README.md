# Homebrew Tap

Personal Homebrew tap maintained by [@Soooda](https://github.com/Soooda).
Release assets are hosted in this repository's GitHub Releases so the
application source repository can remain private.

## Install

### macOS (Apple Silicon)

```sh
brew install --cask Soooda/tap/oci-cloudshell-desktop
```

The cask installs Hack Nerd Font Mono as a dependency. This build is ad-hoc
signed and not notarized.

### Windows (x64)

Download and run
[`oci-cloudshell-desktop-0.2.0-windows-x64.exe`](https://github.com/Soooda/homebrew-tap/releases/download/v0.2.0/oci-cloudshell-desktop-0.2.0-windows-x64.exe).
The installer is per-user and does not require administrator privileges. It is
unsigned, so Windows SmartScreen may warn on first launch.

Install Hack Nerd Font Mono separately from the
[official Nerd Fonts downloads](https://github.com/ryanoasis/nerd-fonts).

### Linux (x86-64)

Download
[`oci-cloudshell-desktop-0.2.0-linux-x64.AppImage`](https://github.com/Soooda/homebrew-tap/releases/download/v0.2.0/oci-cloudshell-desktop-0.2.0-linux-x64.AppImage),
then run:

```sh
chmod +x oci-cloudshell-desktop-0.2.0-linux-x64.AppImage
./oci-cloudshell-desktop-0.2.0-linux-x64.AppImage
```

Install Hack Nerd Font Mono separately. The app refuses to run with
`--no-sandbox`; Linux needs a working Electron sandbox configuration, normally
unprivileged user namespaces.

## Verify downloads

Download [`SHA256SUMS`](https://github.com/Soooda/homebrew-tap/releases/download/v0.2.0/SHA256SUMS)
from the same release and verify the artifact before installing it.

## Casks

| Cask | Description |
|------|-------------|
| `oci-cloudshell-desktop` | Unofficial Electron desktop wrapper for OCI Cloud Shell |
