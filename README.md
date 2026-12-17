# team-mintc Homebrew tap

```sh
brew tap team-mintc/tap
brew trust team-mintc/tap   # recent Homebrew refuses casks from untrusted taps
brew install --cask ccdad
```

| Cask | What it is |
|---|---|
| `ccdad` | Ccdad.app, the macOS menu-bar app and widget for [ccdaddy](https://github.com/team-mintc/ccdaddy), with its own `ccdad` |

The cask is generated from `packaging/homebrew` in the ccdaddy repository at
each release.
