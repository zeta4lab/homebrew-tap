# Zeta4G Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [Zeta4G](https://zeta4.net) Base Edition.

## Supported Platforms

- **macOS Apple Silicon** (`darwin/arm64`)
- **Linux ARM64** (`linux/arm64`)

`x86_64` / Intel architectures are not supported.

## Installation

```bash
brew tap zeta4lab/tap
brew install zeta4g
```

Or in a single command:

```bash
brew install zeta4lab/tap/zeta4g
```

> **Note:** `Formula/zeta4g.rb` is published starting with the first unified ARM64 binary release in [`zeta4lab/zeta4g-releases`](https://github.com/zeta4lab/zeta4g-releases).

## Installed Binaries

Installing `zeta4g` provides three matching binaries from the same signed release:

| Binary | Role |
| --- | --- |
| `zeta4gd` | Zeta4G Base Edition server |
| `z4g` | Edition-neutral CLI client (`shell`, `server`, `admin`, `onto`) |
| `zeta4g-mcp` | MCP stdio bridge for AI coding clients (Claude Code, Codex, Antigravity, etc.) |

## License & Registration

- **Tap & Formula definitions**: Apache License 2.0 (see [`LICENSE`](./LICENSE)).
- **Zeta4G Base Edition server (`zeta4gd`) & MCP bridge (`zeta4g-mcp`)**: Free to use after offline registration under the Zeta4G Registered Use License. Contact `zeta4lab@gmail.com` to obtain `registration.json` and place it at `$(brew --prefix)/var/zeta4g/registration.json` (or set `ZETA4G_REGISTRATION_FILE`).
- **`z4g` CLI**: Apache License 2.0.

## Services & MCP Usage

- `brew services start zeta4g` manages the `zeta4gd` server daemon only.
- `zeta4g-mcp` is not run as a background service; configure your MCP client to spawn `$(brew --prefix)/opt/zeta4g/bin/zeta4g-mcp` over stdio on demand.

## Release Integrity

Every formula update in this tap is generated deterministically from a cryptographically signed `release-manifest.json` published in [`zeta4lab/zeta4g-releases`](https://github.com/zeta4lab/zeta4g-releases) and verified against the pinned production release signing key before publication.
