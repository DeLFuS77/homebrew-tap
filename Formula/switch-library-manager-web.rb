class SwitchLibraryManagerWeb < Formula
  desc "Web app to organize, verify and compress a library of Nintendo Switch games"
  homepage "https://github.com/DeLFuS77/switch-library-manager-web"
  version "2.0.58"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on "vgmstream"

    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.58/switch-library-manager-web-macos-apple.tar.gz"
      sha256 "20a227285107512d94bc6ec1d55aab69e12a7db3ba549b69c532b9977ece349c"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.58/switch-library-manager-web-macos-intel.tar.gz"
      sha256 "e174704f419ba8361ea8f77b7865ca17ea5c4c15911c1ad1ebaea20400f918ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.58/switch-library-manager-web-linux-arm64.tar.gz"
      sha256 "3719994137bc42dddfb6cd8e8de8768c959073114d1dc49ff83186ccdf84dc0f"
    end
    on_intel do
      url "https://github.com/DeLFuS77/switch-library-manager-web/releases/download/2.0.58/switch-library-manager-web-linux-x64.tar.gz"
      sha256 "0a4b731bdfba92767ec3d08a3c795fb926835aa6f451370eec1f28c5090596f7"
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
    <<~EOS
      Start it with
        brew services start switch-library-manager-web
      and open http://localhost:3000. The setup code of the first administrator is in
        #{var}/log/switch-library-manager-web.log
      Settings and data are kept in
        #{var}/switch-library-manager-web
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/switch-library-manager-web --version").strip
  end
end
