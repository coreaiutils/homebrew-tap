cask "mcptray" do
  version "0.1.3"

  on_macos do
    sha256 "fd3c828a97cf922f53ad26d32f5bf841d7ac4d26c74e63ce79a8efbe8371920b"
    url "https://github.com/coreaiutils/mcptray/releases/download/v#{version}/mcptray_#{version}_darwin_universal.tar.gz"

    app "mcptray.app"

    postflight do
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/mcptray.app"]
    end
  end

  on_linux do
    on_intel do
      sha256 "41273d9339f3228c1a132852a7de06a00b786d4679af9bfbb72a0bcce9236dc3"
      url "https://github.com/coreaiutils/mcptray/releases/download/v#{version}/mcptray_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "cb682a83a13f71fb33ce9706a0a31b64ccf43e658d39c703546ce81f5a03ca81"
      url "https://github.com/coreaiutils/mcptray/releases/download/v#{version}/mcptray_#{version}_linux_arm64.tar.gz"
    end

    binary "mcptray"
  end

  name "mcptray"
  desc "Unified desktop tray UI for oactl, mcpgw, and opq"
  homepage "https://github.com/coreaiutils/mcptray"

  livecheck do
    url :url
    strategy :github_latest
  end
end
