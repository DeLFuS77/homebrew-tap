cask "nxpress" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.7.48"

  on_arm do
    sha256 "261c32eff14cd542a1ae68ce9c097d00d16ddc530ab1a29755bdbf3bce76c1f7"
  end
  on_intel do
    sha256 "b2e4506be5d91860132db870f0a32aafa518109f3e45674f4f3378cce7b3ec80"
  end

  url "https://github.com/DeLFuS77/NXPress/releases/download/#{version}/nxpress-#{version}-macos-#{arch}.dmg"
  name "NXPress"
  desc "Compresses, verifies and converts Nintendo Switch game dumps"
  homepage "https://github.com/DeLFuS77/NXPress"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "NXPress.app"
  binary "#{appdir}/NXPress.app/Contents/MacOS/nxpress"

  zap trash: [
    "~/Library/Application Support/NXPress",
    "~/Library/Caches/io.github.delfus77.nxpress",
    "~/Library/Preferences/io.github.delfus77.nxpress.plist",
    "~/Library/Saved Application State/io.github.delfus77.nxpress.savedState",
    "~/Library/WebKit/io.github.delfus77.nxpress",
  ]

  caveats <<~EOS
    NXPress is not notarized by Apple, so macOS stops it the first time.
    Open it once, then allow it in
      System Settings > Privacy & Security > Open Anyway
  EOS
end
