# Homebrew Wellnote

Homebrew tap for [Wellnote CLI](https://www.wellnote.io/cli).

The stable CLI is Developer ID-signed and Apple-notarized for Apple Silicon
and Intel Macs running macOS 12 or later.

> **Note:** This tap is not installable yet. The formula points at the first
> wellnote-named release of the renamed `wellnote_cli` repository, which has
> not been published. The sha256 values are placeholders until then.

```bash
brew install probees1492/wellnote/wellnote
```

Then:

```bash
wellnote help
wellnote doctor
wellnote connect ABC234
```

Upgrade future releases with:

```bash
brew update
brew upgrade wellnote
```
