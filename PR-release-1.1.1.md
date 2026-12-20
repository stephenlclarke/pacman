# Pull Request

## Summary

Prepare Pacman v1.1.1 from the latest main fixes. Update the Cargo version, current download and install examples, release notes and Homebrew guidance.

## Type Of Change

- [x] Documentation update
- [x] Maintenance or workflow update

## Motivation And Context

See [ISSUE-release-1.1.1.md](ISSUE-release-1.1.1.md). The released binaries and formula need a new version containing the current fixes.

## Testing

- [x] Cargo manifest and locked package versions agree.
- [x] Local make ci and native Metal GPU parity pass.
- [x] Markdown and whitespace checks pass.

All four native main build jobs must pass before tagging. Published assets and checksums, the downloaded Mac executable and the Homebrew source installation will be verified before completion.

## Compatibility and remaining risks

No CLI changes. The 80.5% existing Sonar coverage is below the 90% goal because window event handling remains less covered; the release keeps the same gate and exclusions. Native Windows and Linux graphics and audio are not covered by build and help checks. The tap update is a separate change after the source tag is available.

## Contributor Checklist

- [x] Focused change with Conventional Commits.
- [x] Signed commits.
- [x] No credentials included.
