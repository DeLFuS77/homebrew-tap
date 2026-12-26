class SwitchLibraryManagerWeb < Formula
  desc "Web app to organize, verify and compress a library of Nintendo Switch games"
  homepage "https://github.com/DeLFuS77/switch-library-manager-web"
  version "2.0.61"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.61/switch-library-manager-web-macos-apple.tar.gz"
      sha256 "b4a09f7c2a2cd6c85a6a99fe9d7b029f2c4e44a58c5e19224fb038057de73dc4"

      # on Intel, Homebrew would compile it and all it needs, for hours
      depends_on "vgmstream"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.61/switch-library-manager-web-macos-intel.tar.gz"
      sha256 "d17816b5ec79780db14447197d628ba1a9f06c1f5f9a369031a9a8a59648e727"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.61/switch-library-manager-web-linux-arm64.tar.gz"
      sha256 "a4a5b37ed439ee82262bfe3f20eaf2ef00e5aad579376e096c5fd1ce64a4df86"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.61/switch-library-manager-web-linux-x64.tar.gz"
      sha256 "1b6bc360f38123090216fad3cc083cdb93e503635a125f865827336f633f6ea3"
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
