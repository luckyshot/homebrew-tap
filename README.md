# Luckyshot Homebrew Tap

Shared Homebrew tap for BatteryBar, Screeen and Teext. The intended GitHub
repository is `luckyshot/homebrew-tap`.

## Goal

Distribute free macOS menu bar apps through local source builds. Keep existing
GitHub Releases available for direct downloads.

## Installation

After the tap is published, install with

```sh
brew install luckyshot/tap/batterybar
brew install luckyshot/tap/screeen
brew install luckyshot/tap/teext
```

Install the Xcode Command Line Tools first with `xcode-select --install`.
Screeen requires Apple silicon and macOS 14 or later. Launch the installed
apps with

```sh
open "$(brew --prefix batterybar)/BatteryBar.app"
open "$(brew --prefix screeen)/Screeen.app"
open "$(brew --prefix teext)/Teext.app"
```

The apps live in their Homebrew prefixes. Use the same commands after upgrading
if an older copy is running. Remove any manually installed copies from
Applications to avoid launching the wrong version.

## Design

- Store Ruby formulae in `Formula/`, one per app.
- Pin each formula to a GitHub version tag archive and its SHA-256 checksum.
- Compile with the installed Xcode Command Line Tools and install the app bundle
  under the formula prefix. Document how to launch it and enable Open at Login.
- Keep ad-hoc signing for locally built apps. Test whether a clean Homebrew
  installation launches under default Gatekeeper settings before promising
  warning-free installation.
- Update formulae when upstream releases a `vX.Y.Z` tag. Use a pull request
  with the new checksum and macOS build tests before merging.

## Maintenance

Run `python3 scripts/update.py` to update all formulae from the latest
published releases. Pass a package name to update just one. Review the
resulting URLs and checksums before publishing changes.

- [x] Check whether the GitHub tap repository already exists.
- [x] Create formulae for BatteryBar, Screeen and Teext from tagged archives.
- [ ] Test installation, launch, upgrade and uninstall on supported macOS.
- [ ] Add CI for formula builds and checksum validation.
- [ ] Automate release-triggered formula update pull requests. The local update
  script is available now.
- [ ] Add installation instructions to BatteryBar's README.
- [ ] Publish the tap repository on GitHub.

## References

- [Homebrew tap guide](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap)
- [Formula cookbook](https://docs.brew.sh/Formula-Cookbook)
