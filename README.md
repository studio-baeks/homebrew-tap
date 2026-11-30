# Studio Baeks Homebrew Tap

Homebrew casks for Studio Baeks apps.

## BetterTune

Per-app volume, output groups with per-device delay, and EQ for macOS 26 and later. Lives in the menu bar.

```bash
brew install --cask studio-baeks/tap/bettertune
```

Or add the tap once and use the short name:

```bash
brew tap studio-baeks/tap
brew install --cask bettertune
```

Update and remove:

```bash
brew upgrade --cask bettertune           # BetterTune also updates itself through Sparkle
brew uninstall --cask bettertune
brew uninstall --zap --cask bettertune   # also removes settings and caches
```

### About the first launch

BetterTune is signed with a self-signed certificate and is not notarized by Apple. The cask clears the quarantine attribute after installing, so Gatekeeper does not block the first launch. If you installed the DMG by hand instead, see the install section of the [BetterTune README](https://github.com/studio-baeks/BetterTune#install).

### Casks

| Cask | App | Homepage |
| --- | --- | --- |
| `bettertune` | BetterTune | https://bettertune.studiobaeks.com |

## Maintenance

`scripts/release.sh` in the BetterTune repository updates `version` and `sha256` in `Casks/bettertune.rb` and commits here. Do not edit those two lines by hand.

## License

GPL-3.0, the same license as BetterTune.
