# Homebrew tap for UmlCraft and Paxon NT

Casks for macOS 11 or later. Both install the signed and notarized app from the project's
GitHub release; each project's release workflow updates its cask with every release.

## UmlCraft

[UmlCraft](https://umlcraft.com/) is an open source UML modeling tool
([source](https://github.com/udvlp/UmlCraft)):

```bash
brew install --cask udvlp/tap/umlcraft
```

The cask also links `umlcraft-cli`, UmlCraft's command line tool and MCP server, into Homebrew's
`bin`. UmlCraft updates itself; `brew upgrade` is only needed for the version Homebrew records.

## Paxon NT

[Paxon NT](https://www.paxon.app/) is the packet-radio terminal Paxon for Windows, macOS and
Linux ([source](https://github.com/udvlp/Paxon-NT)):

```bash
brew install --cask udvlp/tap/paxon
```

`brew upgrade` installs new releases.
