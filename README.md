# Homebrew tap for UmlCraft

[UmlCraft](https://umlcraft.com/) is an open source UML modeling tool
([source](https://github.com/udvlp/UmlCraft)). Install it on macOS 11 or later with:

```bash
brew install --cask udvlp/tap/umlcraft
```

The cask installs the signed and notarized app and links `umlcraft-cli`, UmlCraft's command line
tool and MCP server, into Homebrew's `bin`. UmlCraft updates itself; `brew upgrade` is only needed
for the version Homebrew records.

UmlCraft's release workflow updates `Casks/umlcraft.rb` with every release.
