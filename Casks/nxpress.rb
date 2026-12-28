cask "nxpress" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.7.46"

  on_arm do
    sha256 "2a2da96da2ff0532d89a7da01d13f3157ffec478a343321c3a392ba1d311e54d"
  end
  on_intel do
    sha256 "9e21a363ec0ab4f237a6d71495ec120f7e4396aa156d873347761ead41f9a425"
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
