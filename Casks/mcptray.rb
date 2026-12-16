cask "mcptray" do
  version "0.1.4"

  on_macos do
    sha256 "ca5290aeee40a6750c4cec746bb2e9ce3883a3a9bcc2763df42f5dfdb5882c35"
    url "https://github.com/coreaiutils/mcptray/releases/download/v#{version}/mcptray_#{version}_darwin_universal.tar.gz"

    app "mcptray.app"

    postflight do
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/mcptray.app"]
    end
  end

  on_linux do
    on_intel do
      sha256 "dfedb5bfafbe8178cd093db036151420ce5e6afb73da8c827deb4ca05b41bd38"
      url "https://github.com/coreaiutils/mcptray/releases/download/v#{version}/mcptray_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "4a8b4f7ba01a91ce2dd3452190a036f649a318ddb4d84f54784ae5fc7bcbe9dd"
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
