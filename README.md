# Homebrew tap of DeLFuS77

[Homebrew](https://brew.sh) recipes for:

- [NXPress](https://github.com/DeLFuS77/NXPress), for macOS:

  ```sh
  brew install --cask DeLFuS77/tap/nxpress
  ```

- [Switch Library Manager Web](https://github.com/DeLFuS77/switch-library-manager-web), for macOS and Linux:

  ```sh
  brew install DeLFuS77/tap/switch-library-manager-web
  brew services start switch-library-manager-web
  ```

  Then open http://localhost:3000.

`brew upgrade` updates them. They need your own `prod.keys`, dumped from your own console; none is included.

NXPress is not notarized by Apple: the first time, open it once and allow it in System Settings › Privacy & Security › Open Anyway.
