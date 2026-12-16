# Homebrew Tap for AuraNotch

Official Homebrew Cask tap for **[AuraNotch](https://github.com/wushaonan/AuraNotch)** — a zero-dependency native Swift 6 macOS Notch Dynamic Island & Flow Productivity Workstation.

## Install

```bash
brew install --cask wushaonan/tap/auranotch
```

If macOS Gatekeeper warns on first launch (unsigned open-source build):

```bash
brew install --cask --no-quarantine wushaonan/tap/auranotch
# or after installation:
xattr -cr /Applications/AuraNotch.app
```

## Upgrade

```bash
brew upgrade --cask auranotch
```
