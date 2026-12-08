# Enuclea Homebrew Tap

Official Homebrew tap for [Enuclea](https://github.com/Enuclea) desktop apps.

## Bulkhead

Workspace-isolated browser for multi-organization work (macOS Apple Silicon, macOS 13 Ventura or later).

### Install

```bash
brew install --cask enuclea/tap/bulkhead
```

> On Homebrew 7+, if prompted that `enuclea/tap` is an untrusted third-party tap, run `brew trust enuclea/tap` first and then re-run the install command.

### Upgrade

```bash
brew upgrade --cask bulkhead
```

### Uninstall

```bash
brew uninstall --cask bulkhead
```

To also remove Bulkhead's local application support files, logs, caches, and preferences:

```bash
brew uninstall --cask --zap bulkhead
```

### Links

- Website: <https://runbulkhead.com>
- Source & Releases: <https://github.com/Enuclea/Bulkhead>
