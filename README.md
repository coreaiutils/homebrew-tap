# Core AI Utils Homebrew Tap

Homebrew casks for [coreaiutils](https://github.com/coreaiutils) tools.

## Install

```bash
brew install --cask coreaiutils/tap/mcpgw
brew install --cask coreaiutils/tap/oactl
brew install --cask coreaiutils/tap/mcptray
brew install --cask coreaiutils/tap/opq
```

Or tap first:

```bash
brew tap coreaiutils/tap
brew install --cask mcpgw oactl mcptray opq
```

## Available Casks

| Cask | Repository | Description |
| :--- | :--- | :--- |
| `mcpgw` | [coreaiutils/mcp-gateway](https://github.com/coreaiutils/mcp-gateway) | Code-Mode MCP gateway with O(1) BM25 tool discovery, sandboxed JS execution, and Context Firewall |
| `oactl` | [coreaiutils/oactl](https://github.com/coreaiutils/oactl) | OAuth 2.1 + MCP, OpenAPI, and GraphQL connection manager for mcpgw |
| `mcptray` | [coreaiutils/mcptray](https://github.com/coreaiutils/mcptray) | Unified desktop tray UI for oactl, mcpgw, and opq |
| `opq` | [coreaiutils/opq](https://github.com/coreaiutils/opq) | Secrets CLI with OS keyring storage and redacted command output |
