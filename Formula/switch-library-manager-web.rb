class SwitchLibraryManagerWeb < Formula
  desc "Web app to organize, verify and compress a library of Nintendo Switch games"
  homepage "https://github.com/DeLFuS77/switch-library-manager-web"
  version "2.0.70"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.70/switch-library-manager-web-macos-apple.tar.gz"
      sha256 "d49ebaccf158b7cdf2e1f5a56ba7b8d126c3a02e28179440ec0ec349fbb7293d"

      # on Intel, Homebrew would compile it and all it needs, for hours
      depends_on "vgmstream"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.70/switch-library-manager-web-macos-intel.tar.gz"
      sha256 "0e8d4288d1b4a2abb59f1c64b3f3d071a1b56f0ec3e15d1dc7d8ce39d0d2311d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.70/switch-library-manager-web-linux-arm64.tar.gz"
      sha256 "74a6f680bc12172110d752a75b8bb19e0b54059bd2b2afd1242ee43f6d6bd974"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.70/switch-library-manager-web-linux-x64.tar.gz"
      sha256 "b64537cb8635768b813d4db4430a6cf79bcf28b607e7be3679587628c103fd13"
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
