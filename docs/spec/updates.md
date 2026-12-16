# Releases and updates

Behavior: [How updates work](../install.md#how-updates-work),
[If you have loomgraph](../install.md#if-you-have-loomgraph), and
[Releasing](../../CONTRIBUTING.md#releasing).

## Requirements

- A release has archives for macOS (Apple silicon and Intel), Linux and WSL
  (x86-64 and Arm), and Windows (x86-64), each with a `.sha256` file and a
  build attestation.
- A release is a tag `v<version>` on `main` that matches the version in
  `symweave/Cargo.toml`, `Cargo.lock`, `plugin/.claude-plugin/plugin.json`,
  and `CHANGELOG.md`.
- A program from a release updates itself once a day, when a Claude Code
  session starts or an agent starts `symweave mcp`. It takes only a newer
  release, over HTTPS, whose archive matches its checksum, and brings the
  plugins that `install` set up to the same version.
  `SYMWEAVE_NO_UPDATE=1` turns the daily check off, and `symweave update`
  runs it right away.
- A program built from source never updates itself.
- loomgraph, Symweave's name up to version 0.3, updates itself to
  `symweave` in the same folder and moves its agents over.

## Checks

- `symweave/tests/update.rs`: a newer release replaces the program, a
  running one too; the same or an older release changes nothing; an archive
  that isn't what it should be changes nothing; a build from source says it
  is one.
- `symweave/tests/install.rs`: `an_update_refreshes_only_the_plugins_already_installed`.
- `symweave/tests/former.rs`: the move from loomgraph.
- `checks/tests/repo.rs`: `the_changelog_names_the_version`. The release
  workflow refuses a tag that disagrees with the version, a section still
  marked unreleased, and a tag off `main`.

## Gaps

- The checksum comes from the same release as the archive. It catches a
  broken download, not a release replaced by someone else, and the update
  doesn't check the build attestation.
- The macOS archives aren't notarized, so macOS may refuse to start the
  program until the user removes its quarantine mark.
- There's no Windows archive for Arm.
