cask "mcptray" do
  version "0.1.0"

  on_macos do
    sha256 "7951a8684e5f3dd540a414f22ffc5e580285a9551d47b9623a8a3f31e36cdf6a"
    url "https://github.com/coreaiutils/mcptray/releases/download/v#{version}/mcptray_#{version}_darwin_universal.tar.gz"

    app "mcptray.app"

    postflight do
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/mcptray.app"]
    end
  end

  on_linux do
    on_intel do
      sha256 "c88fc4768119b1c0b49fe5b80fbcf568b2d4b644d2c63104fd635ecf77b9a21a"
      url "https://github.com/coreaiutils/mcptray/releases/download/v#{version}/mcptray_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "26aab4a1288ee24c7e0b88ce6a4230ca348970265b7d8ef8a74699240769c620"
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
