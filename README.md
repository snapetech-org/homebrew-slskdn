# Soulseek clients for Homebrew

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

Keep the UI private, set unique credentials, and check the download path and shared directories before connecting. Review discovery settings in the guide for your installed version. If testing both clients, separate their ports and writable data.

The formula files above specify the exact archive and checksum for each platform. Check those pins when an application release appears ahead of Homebrew. Include your OS, CPU and formula version in [packaging reports](https://github.com/snapetech-org/homebrew-slskdn/issues).

## Security scanning

Run scripts/security-scan-local.sh for local Semgrep Community Edition and applicable Trivy scans. Public GitHub Actions workflows run these scans on changes and weekly, alongside any existing CodeQL workflow. See [the scanning guide](docs/security-scanning.md) for offline setup and updates. Run scripts/install-security-hooks.sh once to enable the staged Semgrep pre-commit hook.
