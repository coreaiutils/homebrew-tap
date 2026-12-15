cask "oactl" do
  version "0.1.0"

  on_macos do
    on_intel do
      sha256 "da9af8cff360e87057b9a804bc44f2ed0af9fa85528cfd8011879b369c74619f"
      url "https://github.com/coreaiutils/oactl/releases/download/v#{version}/oactl_#{version}_darwin_amd64.tar.gz"
    end
    on_arm do
      sha256 "66d25d796241d6eebe00b57d6f2dd3847cca7cf19bb8d2826735c58b19dc1d36"
      url "https://github.com/coreaiutils/oactl/releases/download/v#{version}/oactl_#{version}_darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "49ba950302d860279527d87f024d64239e7549687d24b90b7b30fe272e447e16"
      url "https://github.com/coreaiutils/oactl/releases/download/v#{version}/oactl_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "a6deeea58ff9ed51f0f49de1cf15b7002b606e507881954b6f724db31b10ef4f"
      url "https://github.com/coreaiutils/oactl/releases/download/v#{version}/oactl_#{version}_linux_arm64.tar.gz"
    end
  end

  name "oactl"
  desc "OAuth 2.1 + MCP, OpenAPI, and GraphQL connection manager for mcpgw"
  homepage "https://github.com/coreaiutils/oactl"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "oactl"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/oactl"]
    end
  end
end
