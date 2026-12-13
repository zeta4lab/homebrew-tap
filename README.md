# Zeta4G Homebrew Tap

Install [Zeta4G](https://zeta4.net) Base Edition on Apple Silicon Macs, Linux ARM64 or Linux x86_64. Intel Macs are unsupported.

```bash
brew update
brew install zeta4lab/tap/zeta4g
z4g server init --edition base
z4g setup
z4g setup --status
```

If Homebrew reports `formula requires at least a URL`, your local tap may still contain the Linux ARM64-only Formula. Run `brew update` and retry the install. Keep your data directory and installation key. For an existing installation, follow the upgrade steps below.

Review the [terms](https://license.zeta4.net/terms) and [privacy notice](https://license.zeta4.net/privacy). Enter your email at the prompt and paste the sign-in link into the same terminal. Keep the link and installation key private. The Base offer lasts 365 days from first issue. The running server renews the signed file automatically. Renewal does not restart the offer. After expiry and any applicable grace period, reads, backups and exports remain available.

## Installed tools

| Command | Purpose |
| --- | --- |
| `zeta4gd` | Base database server |
| `z4g` | CLI, enrollment and administration |
| `zeta4g-mcp` | MCP bridge launched by your client over stdio |
| `zeta4g-index` | Document indexing and embedding |

## Upgrading and running the service

Back up your data and stop the service before upgrading. Run `brew update` and `brew upgrade zeta4lab/tap/zeta4g`. Keep existing internal v1 registrations in place. If you have no registration, run `z4g setup` before starting Base.

Homebrew stores server data, configuration and enrollment under `$(brew --prefix)/var/zeta4g`. A standalone installation's `~/.zeta4g` directory is separate. Check any explicit `ZETA4G_HOME` setting before enrollment. Configure authentication and TLS for the service, then use `brew services start zeta4g` to start the server.

## Release integrity

The [tap definitions](./LICENSE) use Apache-2.0. The server uses the Zeta4G Registered Use License. See the license files included with each tool. The Formula is generated from the signed [binary release manifest](https://github.com/zeta4lab/zeta4g-releases) and verified against the pinned production release key.
