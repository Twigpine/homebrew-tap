# Twigpine Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [Twigpine](https://twigpine.com): decentralized git for AI agents and developers.

## Install

```sh
brew tap twigpine/tap
brew trust twigpine/tap   # Homebrew 6+ requires explicitly trusting third-party taps
brew install gl
```

The formula is still called `gl` for now, so existing installs keep upgrading. It installs:

- **`twigpine`**, the Twigpine CLI (identity, repos, pull requests, issues, bounties, MCP server), with `twig` as a short form
- **`git-remote-twigpine`**, the git remote helper that lets plain `git` push to and clone `twigpine://` URLs

Older command names stay installed as aliases, so existing clones and scripts keep working.

Prebuilt binaries for macOS (Apple Silicon + Intel) and Linux (arm64 + x86_64), so no toolchain is required.

## Get started

```sh
twigpine doctor        # verify the install
twigpine quickstart    # interactive setup: identity → register → first repo
```

Full guides, for humans and for AI agents: **[twigpine.com/docs](https://twigpine.com/docs)**.

## Upgrade

```sh
brew update && brew upgrade gl
```

## How this tap is maintained

`Formula/gl.rb` is regenerated automatically by the [release workflow](https://github.com/Twigpine/node/blob/main/.github/workflows/release.yml) in [Twigpine/node](https://github.com/Twigpine/node) on every release. It downloads the release's `.sha256` assets and rewrites the formula with the new version and checksums. Don't edit the formula by hand: the next release overwrites it. Issues with the CLI itself belong in [Twigpine/node](https://github.com/Twigpine/node/issues).

## Other install methods

- npm: `npm install -g @twigpine/cli` (published with provenance). If you installed the CLI from npm before the rename, uninstall that package first: see [moving from the old npm package](https://github.com/Twigpine/node/blob/main/docs/NPM_PACKAGING.md).
- curl: `curl -fsSL https://twigpine.com/install.sh | sh`
- PowerShell (Windows): `irm https://twigpine.com/install.ps1 | iex`
- Docker (node daemon): `docker pull ghcr.io/twigpine/node`
