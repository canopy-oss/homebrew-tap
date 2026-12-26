# Canopy Homebrew Tap

Official Homebrew tap for [Canopy](https://github.com/canopy-oss/canopy).

## Install

### Standalone CLI (no server)

```bash
brew install canopy-oss/tap/canopy
```

### Server + CLI (local self-hosted)

```bash
brew install canopy-oss/tap/canopy-server
brew services start canopy-oss/tap/canopy-server
canopy-server tenant setup --open
```

### Native macOS Desktop App

```bash
brew install --cask canopy-oss/tap/canopy
```

Formulae in `Formula/` and `Casks/` are published automatically by CI on `v*` release tags in [`canopy-oss/canopy`](https://github.com/canopy-oss/canopy).
