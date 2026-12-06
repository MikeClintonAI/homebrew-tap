# homebrew-tap

Official Homebrew Tap for **[Zero Shot](https://zeroshot.now)** — instant system-wide and terminal AI text rewriting across 996 specialized lenses.

## Install

### Zero Shot CLI (`zs`)

```bash
brew install MikeClintonAI/tap/zs
```

Verify installation:

```bash
zs --version
zs login        # 50 free transforms + synced Voice DNA
```

### Zero Shot Desktop App (macOS Apple Silicon & Intel)

```bash
brew install --cask MikeClintonAI/tap/zeroshot
```

Or tap once and install both:

```bash
brew tap MikeClintonAI/tap
brew install zs
brew install --cask zeroshot
```

## Upgrade

```bash
brew update
brew upgrade zs
brew upgrade --cask zeroshot
```

## Verified Checksums

| Package | Version | Source | SHA-256 |
|---|---|---|---|
| `zs` (Formula) | `2.5.0` | `https://zeroshot.now/download/zs.mjs` | `578a99b01e169511113ee72a9749693d38f8f29c755fbc08a33752da13a87a11` |
| `zeroshot` (Cask, arm64) | `2.3.21` | `Zero Shot-2.3.21-arm64.dmg` | `46798c2e59964272eb8b75e216e9c9ae7e7f90710223a97f9784e2cecb3390e1` |
| `zeroshot` (Cask, intel) | `2.3.21` | `Zero Shot-2.3.21.dmg` | `c4170c19e2de1abf7affebfa6806b864e86fea2c7a7f365652b9e892e2591961` |

## License

MIT — see [LICENSE](./LICENSE).
