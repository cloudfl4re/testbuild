# Windows libmpv Builder

GitHub Actions workflow for cross-compiling static Windows `libmpv` runtime archives (`libmpv-windows-x64.zip`, `libmpv-windows-x86.zip`, `libmpv-windows-arm64.zip`) from [`cloudfl4re/mpv`](https://github.com/cloudfl4re/mpv).

## Usage

Run the **Build Windows libmpv** workflow manually from the Actions tab (or via `gh workflow run build-libmpv-windows.yml`).

Published releases contain:
- `libmpv-windows-x64.zip`
- `libmpv-windows-x86.zip`
- `libmpv-windows-arm64.zip`
- `native-downloads.json` (versioned release URLs and SHA-256 checksums for VideoPlayer)
