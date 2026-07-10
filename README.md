# homebrew-stickydo

Homebrew tap for [StickyDo](https://github.com/enyoghasim/sticky-do), a
native macOS menu-bar todo list.

## Install

```
brew install --cask enyoghasim/stickydo/stickydo
```

## Notes

StickyDo isn't code-signed with a paid Developer ID or notarized yet (see
the main repo's `README.md` / `CLAUDE.md` for why). This cask's
`postflight` block strips the quarantine flag Homebrew applies on
download, so `brew install` works without any manual Gatekeeper
click-through — this is an interim measure until a paid Apple Developer
account is set up and the app is signed + notarized properly, at which
point this postflight step should be removed.

## Updating the cask for a new release

1. Build a Release `StickyDo.app` from the main repo
   (`scripts/build-macos-release.sh` there).
2. Zip it as `StickyDo-v<version>.zip` and compute its checksum:
   `shasum -a 256 StickyDo-v<version>.zip`
3. Create a release on **this** repo tagged `v<version>` with that zip
   attached.
4. Bump `version` and `sha256` in `Casks/stickydo.rb` to match.
