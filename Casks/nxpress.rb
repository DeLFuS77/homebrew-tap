cask "nxpress" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.7.49"

  on_arm do
    sha256 "ec69311c3d954f4a3067aae2fc45424d310dc2b0ba239431d0fa4424ed459a1c"
  end
  on_intel do
    sha256 "cafeea6d721f0a62ac18bd019aad1b4718026318de26fa7b7729ea65aaacf3a5"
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
