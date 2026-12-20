# Publish Pacman v1.1.1

## Prerequisites

The latest main fixes and the previous four-platform release build were checked. No credentials are included.

## Steps to reproduce

Compare main, the published v1.1.0 release and the Homebrew Pacman formula.

## Expected behaviour

The current fixes are available as versioned binaries and a checksum-verified Homebrew source installation, with matching documentation.

## Actual behaviour

The latest dependency, Windows build, Sonar coverage and documentation fixes are on main. The formula still points to version 1.0.0 revision 1 and an older commit archive.

## Environment

Rust, GitHub Actions, GitHub Releases and the stephenlclarke/tap Homebrew tap.

## Delivery

Publish unused tag v1.1.1 after exact-commit native validation. Download and verify all four archives and their checksum manifest. Update the tap formula to the tag archive and verified source SHA256, remove the old revision and make HEAD follow main. Validate the formula and update the source, binary and Homebrew instructions.

## Compatibility and remaining risks

No gameplay or CLI changes in release preparation. Native graphical and audio operation on Windows and Linux remains outside the non-graphical checks. Hosted runner allocation can delay publication; retry infrastructure failures without changing the release tag.
