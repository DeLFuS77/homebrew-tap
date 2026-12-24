class SwitchLibraryManagerWeb < Formula
  desc "Web app to organize, verify and compress a library of Nintendo Switch games"
  homepage "https://github.com/DeLFuS77/switch-library-manager-web"
  version "2.0.60"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.60/switch-library-manager-web-macos-apple.tar.gz"
      sha256 "62baf2541004c281c5dbf76988fd6e52f56d8016d4dcdc0c4fb809defd217975"

      # on Intel, Homebrew would compile it and all it needs, for hours
      depends_on "vgmstream"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.60/switch-library-manager-web-macos-intel.tar.gz"
      sha256 "0c72363f905a43cf1013d9e33309e915ed40a83c7b8a97027cd53c8bb761803c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.60/switch-library-manager-web-linux-arm64.tar.gz"
      sha256 "8a2a84a80ed3c48cadeb28ae9fa468dcf1bca1d9e01f358f63fd43604bc4d7b6"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.60/switch-library-manager-web-linux-x64.tar.gz"
      sha256 "b8afa0cb42c64167a309bb67b444ef5c2f18fac58feb2d3e2856b018f603c4fb"
    end
  end

  def install
    libexec.install Dir["*"]
    # the settings and the library stay when Homebrew replaces the program
    (var/"switch-library-manager-web").mkpath
    (bin/"switch-library-manager-web").write_env_script libexec/"switch-library-manager-web",
                                                        SLM_DATA_DIR: var/"switch-library-manager-web"
  end

  service do
    run opt_bin/"switch-library-manager-web"
    keep_alive true
    environment_variables SLM_OPEN_BROWSER: "false"
    log_path var/"log/switch-library-manager-web.log"
    error_log_path var/"log/switch-library-manager-web.log"
  end

  def caveats
    text = <<~EOS
      Start it with
        brew services start switch-library-manager-web
      and open http://localhost:3000. The setup code of the first administrator is in
        #{var}/log/switch-library-manager-web.log
      Settings and data are kept in
        #{var}/switch-library-manager-web
    EOS
    if OS.mac? && Hardware::CPU.intel?
      text += <<~EOS
        To play the music of the games, it needs vgmstream, which Homebrew compiles on Intel (it takes long):
          brew install vgmstream
      EOS
    end
    text
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/switch-library-manager-web --version").strip
  end
end
