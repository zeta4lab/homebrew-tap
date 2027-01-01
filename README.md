<img src="assets/zeta4g-badge.svg" alt="Zeta4G logo: a gray cat under a swirling night sky" width="128" height="128">

# Zeta4G Homebrew Tap

## Server license and hosted services

The [Apache-2.0 license](LICENSE) covers the tap definitions. It does not cover
the Zeta4G name or logo, including `assets/zeta4g-badge.svg`. The downloaded
server has separate terms. After installation, see
`$(brew --prefix)/share/doc/zeta4g/LICENSE`.

Zeta4G Base releases v1.0.1 through v1.11.0 require registration under the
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
| `zeta4g-mcp` | MCP bridge for local stdio or remote Streamable HTTP |
| `zeta4g-index` | Document indexing and embedding |
| `zeta4g-auth` | Optional OAuth authorization server for remote MCP access. Start it separately. |

## What's new in Base v1.11.0

[Base v1.11.0](https://github.com/zeta4lab/homebrew-tap/releases/tag/v1.11.0)
reduces memory growth during repeated reads. Readiness checks now verify the
audit journal against a consistent snapshot while other requests add records.

The owner's CLI can submit sessions, turns, steps and corrections with
`z4g memory work`. Only a personal OAuth connection with an explicit `records`
list can submit work for the named agents. Upgrading leaves that list unset.
Review prompts and tool output before sending them. The separate `secrets`
permission added in v1.10.0 remains optional.

## Connect a personal GitHub repository

[Base v1.11.0](https://github.com/zeta4lab/homebrew-tap/releases/tag/v1.11.0) and
[Pantry 0.6.2](https://github.com/zeta4lab/zeta4g-plugins/releases/tag/v0.6.2)
let Codex, Claude Code and Antigravity CLI share a personal project. With
personal OAuth write access, approve the parent folder and GitHub owner in
your account. On the first development request, Pantry verifies the repository
and uses its existing project or creates an empty one. Manual mappings take
priority. Linking a repository does not send work records.

In a registered personal write checkout, Pantry defaults to saving at most
one reviewed, de-identified summary per task. You can opt out per checkout.
Codex and Claude Code also respect account settings and project exclusions.
See [personal autosave](https://github.com/zeta4lab/zeta4g-plugins/blob/v0.6.2/docs/personal-autosave.md).

After a Codex plugin update, review all ten commands in `/hooks`, including both
`PreToolUse` hooks. Approve the ones you trust and reopen Codex.

See the [personal OAuth setup guide](https://github.com/zeta4lab/homebrew-tap/wiki/Remote-Personal-OAuth-and-Memory-MCP).

## Upgrading and running the service

[Base v1.9.1](https://github.com/zeta4lab/homebrew-tap/releases/tag/v1.9.1) fixes a case where a timed-out Cypher statement could leave writes behind. Pending writes roll back if the deadline expires before commit. A commit already in progress can still finish. The storage format is unchanged.

1. Back up your data. If you run remote personal OAuth, also back up the authorization database, its record key and service configuration. Exclude folders that should stay local before enabling automatic connections. Earlier releases did not record past repository removals.
2. Stop your services, then run `brew update` and `brew upgrade zeta4lab/tap/zeta4g`. Keep existing internal v1 registrations in place. For v2, check `z4g setup --status` before restarting. If you have no registration, run `z4g setup` before starting Base.
3. Start Base first. For existing 2.x memory installations, keep MCP stopped. Register the new `zeta4g-mcp --memory-schema` output in the existing memory database and run `zeta4g-mcp --memory-init` for ontology 2.2.0. See the [upgrade and rollback guide](https://github.com/zeta4lab/homebrew-tap/wiki/Backup-Restore-Upgrade-and-Troubleshooting).
4. Start `zeta4g-mcp` and then `zeta4g-auth` if used. Check existing grants and revoked connections. Update Pantry last. If you remove a manual mapping in v1.9.0 or later, automatic reconnection stays blocked until you register that repository again.

Homebrew stores server data, configuration and enrollment under `$(brew --prefix)/var/zeta4g`. A standalone installation's `~/.zeta4g` directory is separate. Check any explicit `ZETA4G_HOME` setting before enrollment. Configure authentication and TLS for the service, then use `brew services start zeta4g` to start the server.

## Release integrity

The [tap definitions](./LICENSE) use Apache-2.0. The server uses the Zeta4G Registered Use License. See the license files included with each tool. The Formula is generated from the signed [binary release manifest](https://github.com/zeta4lab/homebrew-tap/releases/latest) and verified against the pinned production release key.
