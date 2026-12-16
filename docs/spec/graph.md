# The graph

Behavior: [What the graph holds](../graph.md),
[When the graph is built](../commands.md#when-the-graph-is-built),
[How accuracy is measured](../accuracy.md), and the list of languages in the
[README](../../README.md#languages).

## Requirements

- Nodes come from parsing with tree-sitter, never from a model. The same
  files, with the same answers kept from `link-docs`, give the same bytes in
  `graph.json`.
- A call, a read of a constant, or an inheritance is linked only when
  exactly one definition fits. If none or several fit, there's no link.
- Every file that the ignore files don't exclude is a node. A file that
  can't be read (over 1 MiB, not UTF-8, with a path that isn't UTF-8, or in
  a folder that can't be opened) is left out and named.
- Each language comes with a sample project and the graph it must give, in
  `symweave/tests/samples/`.
- Commands that read the graph build it when it's missing or older than the
  files, with no `build` first. A rebuild parses only the files that changed
  and gives the same graph as a build from nothing. Two builds that start
  together don't both build.
- The user's home folder, or one above it, is never built on its own.
- Everything is written to `symweave-out/` in the project, never through a
  link.
- For each project in `accuracy/projects.toml`, the precision and recall
  of the graph's calls, and of its reads of constants where the index has
  them, stay at or above the floors set there.

## Checks

- `symweave/tests/languages.rs`: a test for each language against its
  sample, `every_language_has_a_sample`, and
  `the_same_files_give_the_same_bytes`.
- `symweave/tests/fresh.rs`: building when the graph is missing and after a
  change, rebuilding only what changed, finding the project, the home
  folder, builds that start together, links in the output folder, and files
  left unread.
- `symweave/tests/walk.rs`, `symweave/tests/manifests.rs`,
  `symweave/tests/nesting.rs` (deeply nested code in each language), and
  `symweave/tests/chains.rs` (a chain of 20,000 calls read within a minute).
- `accuracy`: CI measures this repository on every push and every project in
  `accuracy/projects.toml` once a week, and fails below a floor.

## Gaps

- A method called on a value whose type only the compiler infers, such as a
  loop variable, gets no link. That's most of what the graph misses.
- The accuracy check covers Rust, Go, TypeScript, Python, JavaScript, Dart,
  Kotlin, and Swift. The other languages are checked only against their
  samples.
