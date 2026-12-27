class SwitchLibraryManagerWeb < Formula
  desc "Web app to organize, verify and compress a library of Nintendo Switch games"
  homepage "https://github.com/DeLFuS77/switch-library-manager-web"
  version "2.0.62"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.62/switch-library-manager-web-macos-apple.tar.gz"
      sha256 "a1c49ced95783d1f6c53d642f9d089bca258969a8fbf295cf282742da3841ade"

      # on Intel, Homebrew would compile it and all it needs, for hours
      depends_on "vgmstream"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.62/switch-library-manager-web-macos-intel.tar.gz"
      sha256 "7c9f5eede34ad2db3c0c2574bf787d4419c9790f0ab55cc481898d39ac967b9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.62/switch-library-manager-web-linux-arm64.tar.gz"
      sha256 "2983cff9ca8e328776aedbb3c062b277ff9e22165844f592a189b578ccc5fc8c"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.62/switch-library-manager-web-linux-x64.tar.gz"
      sha256 "c714ef653449eb46d2cb4b584337659b2a56dfba97bbc1f4a5384bda714c1976"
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
