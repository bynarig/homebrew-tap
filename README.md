# Homebrew Tap for Soundpad

Official Homebrew tap for **[Soundpad for Mac](https://soundpad.bynarig.stream/)** — a free, open-source macOS soundboard with a built-in virtual microphone.

## Install

```bash
brew tap bynarig/tap
brew trust bynarig/tap
brew install --cask bynarig/tap/soundpad
```

> On older Homebrew versions without `brew trust`, simply run `brew install --cask bynarig/tap/soundpad`.

Homebrew automatically verifies the official SHA-256 checksum of every release from [`bynarig/soundpad`](https://github.com/bynarig/soundpad/releases) and clears macOS's download quarantine flag so Soundpad opens without a false-positive warning.

## Upgrade

```bash
brew upgrade --cask soundpad
```

## Uninstall

```bash
brew uninstall --cask soundpad
```
