# Homebrew Tap for XiZiTerm

Official macOS [Homebrew](https://brew.sh) Tap for [**XiZiTerm**](https://github.com/zcc0030/XiZiTerm) (supports both Apple Silicon rm64 and Intel x64, automatically removing macOS Gatekeeper quarantine after installation).

## Install

```bash
brew tap zcc0030/tap
brew install --cask xiziterm
```

## Upgrade & Uninstall

```bash
# Upgrade to latest release
brew update && brew upgrade --cask xiziterm

# Uninstall app (keep local encrypted vault)
brew uninstall --cask xiziterm

# Uninstall and remove all local app data
brew uninstall --cask --zap xiziterm
```