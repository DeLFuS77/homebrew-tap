class SwitchLibraryManagerWeb < Formula
  desc "Web app to organize, verify and compress a library of Nintendo Switch games"
  homepage "https://github.com/DeLFuS77/switch-library-manager-web"
  version "2.0.66"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.66/switch-library-manager-web-macos-apple.tar.gz"
      sha256 "fe12bd514ff2fdb25f06616b89ed862576486297212f3118d06b58dcbeaf4eee"

      # on Intel, Homebrew would compile it and all it needs, for hours
      depends_on "vgmstream"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.66/switch-library-manager-web-macos-intel.tar.gz"
      sha256 "e860e27f3ed2be3aeda3e3579a9c6b29a51165640d58ce7bbe23b4d6904adb04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.66/switch-library-manager-web-linux-arm64.tar.gz"
      sha256 "273160ee6680eb58099f4b907311727a9f9ae5f211ab0295201e06a09521cc0e"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.66/switch-library-manager-web-linux-x64.tar.gz"
      sha256 "0deae76bdf725c4c3bb91392c94f6a14b65e4a036891d16f9a9ebb06e39e1985"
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
