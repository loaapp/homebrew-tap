<h1 align="center">Loa Homebrew Tap</h1>

<p align="center">
  <em>Loa's command-line tools, installed with Homebrew.</em>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#the-token">The token</a> ·
  <a href="#how-it-is-updated">How it is updated</a> ·
  <a href="#license">License</a>
</p>

---

## What is in it?

| Formula | What it is |
|---|---|
| **arbor** | the `arbor` binary: Arbor's node and its CLI, from the latest release of [loaapp/arbor](https://github.com/loaapp/arbor) |
| **workspace** | the Workspace daemon, from the latest release of [loaapp/workspace](https://github.com/loaapp/workspace), with a `brew services` LaunchAgent (`run.loa.workspace`, loopback, logs in `~/Library/Logs/Workspace/`) |
| **loa** | Loa's command line for customers and their agents (tokens, usage, sandboxes), from the latest `loa-v*` release of [loaapp/loa-edge-services](https://github.com/loaapp/loa-edge-services) |
| **loa-admin** | Loa's operators' command line (tenants, apps, identity and billing, over the admin API; `edge` until 0.3.0), from the same release |

Platforms: arbor for macOS on Apple silicon, workspace for macOS on Apple silicon and
Intel (the darwin binaries are signed with Loa's Developer ID and notarized), and both for
Linux on amd64 and arm64. loa is for macOS on Apple silicon and Linux on amd64 and arm64;
its darwin binary carries the Go linker's ad-hoc signature, not Loa's Developer ID, and is not
notarized. The token below must read loaapp/workspace as well to install workspace, and
loaapp/loa-edge-services to install loa.

## Install

This tap and the releases it installs are private, so Homebrew needs two credentials:
git's, to clone the tap (the one you use for loaapp already), and a token in
`HOMEBREW_GITHUB_API_TOKEN`, to download the release (below).

```sh
export HOMEBREW_GITHUB_API_TOKEN=<your token>   # in your shell's profile
brew tap loaapp/tap
brew trust loaapp/tap                           # Homebrew 7 loads no formula from an untrusted tap
brew install arbor
arbor --version
```

`brew upgrade arbor` takes the next release once the tap has it. `brew uninstall arbor`
and `brew untap loaapp/tap` take it all away.

## The token

A fine-grained personal access token on GitHub (Settings → Developer settings →
Fine-grained tokens):

- **Resource owner:** loaapp
- **Repository access:** only `loaapp/arbor` (and `loaapp/workspace`, for workspace)
- **Permissions:** Contents, read-only (Metadata, read-only, comes with it)

Homebrew hands this variable to the download and to nothing else. Without it the
install stops and says the repository is private. A token that cannot read
`loaapp/arbor` fails to read the release.

`gh auth token` works too, if your `gh` login can read loaapp/arbor. It carries more
access than the download needs.

## Workspace as a service

`brew install workspace` prints the steps (its caveats): write the configuration once under
`~/Library/Application Support/run.loa.workspace/config/`, set `root` to your repository (and
`listen`, if 127.0.0.1:7443 is taken), mint a token with `workspace token new`, then
`brew services start workspace`. The daemon runs as you, comes back at login and listens on
loopback. `brew services stop workspace` stops it. The formula writes nothing under your home.

## How it is updated

`Formula/arbor.rb` is written by loaapp/arbor's release workflow, `Formula/workspace.rb`
by loaapp/workspace's, and `Formula/loa.rb` and `Formula/loa-admin.rb` by loaapp/loa-edge-services' (on a `loa-v*` tag,
`scripts/tap-formula.sh` there), never by hand. After a
`v*` tag is released, the workflow writes the formula from the release's
`checksums.txt` (`scripts/tap-formula.sh` there) and pushes it here. The download
strategy for a private repository's release assets is `lib/private_release.rb`. It
finds the asset on the tag's release through the GitHub API and downloads it with
`Accept: application/octet-stream`.

## License

Proprietary, all rights reserved: see `LICENSE.md`. The intended public licence is the
Functional Source License 1.1 with MIT as its future licence (FSL-1.1-MIT), each release
becoming MIT two years after it is made available. That is a statement of intent, not a
grant.
