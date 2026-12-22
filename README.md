<img src="assets/zeta4g-badge.svg" alt="Zeta4G logo: a gray cat under a swirling night sky" width="128" height="128">

# Zeta4G Homebrew Tap

## Server license and hosted services

The [Apache-2.0 license](LICENSE) covers the tap definitions. It does not cover
the Zeta4G name or logo, including `assets/zeta4g-badge.svg`. The downloaded
server has separate terms. After installation, see
`$(brew --prefix)/share/doc/zeta4g/LICENSE`.

Zeta4G server v1.0.1 requires registration under the
[Registered Use License 1.3](./licenses/Registered-Use-1.3.txt).
Registered users may run it locally or on remote or cloud infrastructure they
control for personal or internal organizational use. Offering Zeta4G or its
functionality to third parties as SaaS, hosting, a managed service or a cloud
service requires separate written permission from the copyright owner.
This applies to paid and free services, including access via APIs and plugins.

Server v1.0.0 retains its [Registered Use License 1.2](./licenses/Registered-Use-1.2.txt).
Earlier grants and separately licensed components retain their original terms.

## Install Base

Install [Zeta4G](https://zeta4.net) Base Edition on Apple Silicon Macs, Linux ARM64 or Linux x86_64. Intel Macs are unsupported.

```bash
brew update
brew install zeta4lab/tap/zeta4g
z4g server init --edition base
z4g setup
z4g setup --status
```

If Homebrew reports `formula requires at least a URL`, your local tap may still contain the Linux ARM64-only Formula. Run `brew update` and retry the install. Keep your data directory and installation key. For an existing installation, follow the upgrade steps below.

## Register and manage Base

New registrations require v0.39.0 or later. In `z4g setup`, choose KRW or USD, review the [terms](https://license.zeta4.net/terms) and [privacy notice](https://license.zeta4.net/privacy), then confirm the international transfer. Enter your email and paste the sign-in link into the same terminal. Keep the link and installation key private.

After verification, Polar receives your email, account ID, registration reference and selected currency to start one **365-day trial without a card**. The running server automatically refreshes your signed license. Refreshing it or reinstalling does not restart the trial.

Without a payment method, the trial ends without a charge. To subscribe, sign in to [My license](https://license.zeta4.net/account/en/) and add billing details in Polar. If you subscribe during the trial, billing starts at trial end and repeats monthly until canceled. The price per device is US$5 or ₩7,000 in the currency you chose. Review taxes and the total in Polar.

When access expires, you can still read, back up and export your data. Resuming in the 14 days after trial expiry starts billing immediately. See the [English guide](https://license.zeta4.net/base/en/) or [한국어 안내](https://license.zeta4.net/base/ko/) for billing, cancellation and support.

## Installed tools

| Command | Purpose |
| --- | --- |
| `zeta4gd` | Base database server |
| `z4g` | CLI, enrollment and administration |
| `zeta4g-mcp` | MCP bridge launched by your client over stdio |
| `zeta4g-index` | Document indexing and embedding |

## Upgrading and running the service

Back up your data and stop the service before upgrading. Run `brew update` and `brew upgrade zeta4lab/tap/zeta4g`. Keep existing internal v1 registrations in place. For v2, check `z4g setup --status` before restarting. If you have no registration, run `z4g setup` before starting Base.

Homebrew stores server data, configuration and enrollment under `$(brew --prefix)/var/zeta4g`. A standalone installation's `~/.zeta4g` directory is separate. Check any explicit `ZETA4G_HOME` setting before enrollment. Configure authentication and TLS for the service, then use `brew services start zeta4g` to start the server.

## Release integrity

The [tap definitions](./LICENSE) use Apache-2.0. The server uses the Zeta4G Registered Use License. See the license files included with each tool. The Formula is generated from the signed [binary release manifest](https://github.com/zeta4lab/homebrew-tap/releases/latest) and verified against the pinned production release key.
