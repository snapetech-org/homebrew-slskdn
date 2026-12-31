# Soulseek clients for Homebrew

<p align="center">
  <a href="https://github.com/snapetech-org/slskdN/releases/latest"><img src="https://img.shields.io/github/v/release/snapetech-org/slskdN?sort=date&amp;label=slskdN%20release&amp;color=007ec6" alt="slskdN application release"></a>
  <a href="https://github.com/snapetech-org/slskr/releases/latest"><img src="https://img.shields.io/github/v/release/snapetech-org/slskr?sort=date&amp;label=slskR%20release&amp;color=007ec6" alt="slskR application release"></a>
  <br>
  <a href="Formula/slskdn.rb"><img src="https://img.shields.io/badge/homebrew-slskdn-007ec6?logo=homebrew&amp;logoColor=white" alt="homebrew slskdn"></a>
  <a href="Formula/slskr.rb"><img src="https://img.shields.io/badge/homebrew-slskr-007ec6?logo=homebrew&amp;logoColor=white" alt="homebrew slskr"></a>
  <a href="#install-one-client"><img src="https://img.shields.io/badge/tap-setup-5865f2" alt="tap setup"></a>
</p>

Install either of two self-hosted clients using a formula from this tap. Each client runs its own daemon and provides a web interface.

| Client | Binaries selected by the formula | Start here |
| --- | --- | --- |
| [slskdN](Formula/slskdn.rb) | Intel or Apple silicon Mac, x86-64 Linux with glibc | [Setup and privacy defaults](https://github.com/snapetech-org/slskdN#readme) |
| [slskR](Formula/slskr.rb) | Intel or Apple silicon Mac, x86-64 or ARM64 Linux | [Installation and configuration](https://github.com/snapetech-org/slskr#readme) |

## Install one client

```sh
brew tap snapetech-org/slskdn
brew info snapetech-org/slskdn/slskdn
brew install snapetech-org/slskdn/slskdn
```

For the Rust client, use `brew install snapetech-org/slskdn/slskr` after tapping. The slskdN formula provides both `slskd` and `slskdn`. Check for an existing `slskd` installation and back up its configuration before linking or launching another daemon.

## First launch and upgrades

Keep the UI private, set unique credentials, and check the download path and shared directories before connecting. Public DHT discovery is enabled by default and may expose the server's public IP address and advertised port to peers. It is not an anonymity feature. Before first launch, set `dht.lan_only: true` to skip public discovery; after launch, use System policies, choose **Save DHT**, and restart if prompted. See the [discovery guide](https://github.com/snapetech-org/slskdN/blob/main/docs/networking/privacy.md). If testing both clients, separate their ports and writable data.

The formula files above specify the exact archive and checksum for each platform. Check those pins when an application release appears ahead of Homebrew. Include your OS, CPU and formula version in [packaging reports](https://github.com/snapetech-org/homebrew-slskdn/issues).

## Security scanning

Run scripts/security-scan-local.sh for local Semgrep Community Edition and applicable Trivy scans. Public GitHub Actions workflows run these scans on changes and weekly, alongside any existing CodeQL workflow. See [the scanning guide](docs/security-scanning.md) for offline setup and updates. Run scripts/install-security-hooks.sh once to enable the staged Semgrep pre-commit hook.
