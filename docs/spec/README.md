# Symweave: what it must do

These pages list what Symweave must do, where its behavior is described, and
which checks confirm it. They live next to the code, so one commit changes
both: a change in behavior updates its page here in the same commit, and a
page that no longer matches the code means a bug in one of them.

How Symweave behaves is already written down for its users, in the
[README](../../README.md) and the other pages of `docs/`. These pages don't
repeat it. Each one states the requirements of one part, links to the
description of its behavior, and names the tests that check it. Anything
not done yet goes under "Gaps", never in the present tense.

| Page | What it covers | Behavior |
|---|---|---|
| [graph.md](graph.md) | What the graph holds, when it's built, and how accurate its links are | [What the graph holds](../graph.md), [How accuracy is measured](../accuracy.md) |
| [answers.md](answers.md) | `query`, `explain`, `path`, `impact`, `view`, `status`, and the MCP server | [Commands in detail](../commands.md) |
| [documents.md](documents.md) | Markdown in the graph, and the links a model adds with `link-docs` | [Documents](../graph.md#documents), [link-docs](../commands.md#link-docs) |
| [agents.md](agents.md) | `install`, `uninstall`, the plugins, and the hooks | [Agents](../agents.md) |
| [updates.md](updates.md) | Releases, updates, and the move from loomgraph | [Installing Symweave](../install.md) |

## Everywhere

- Symweave runs on the user's computer and doesn't collect usage data. It
  goes online only to check for updates and, when the user runs it,
  for `link-docs`. [SECURITY.md](../../SECURITY.md) lists everything it
  reads, writes, and sends, and what counts as a vulnerability.
- The program has no `unsafe` code: `symweave/src/main.rs` forbids it.

## Terms

- **Node**: a file, a definition (function, method, type, constant), or a
  heading of a Markdown document.
- **Link**: what connects two nodes. In `graph.json` its kind is one of
  `contains`, `calls`, `references` (a read of a constant), `implements`,
  `inherits`, `imports`, `runs`, `links`, `mentions`, and `about`.
- **`via`**: how a link to a definition was found, from `type`, the most
  certain, to `tree`, the least
  ([What a link rests on](../commands.md#what-a-link-rests-on)).
- **Project**: the nearest folder, the current one or one above it, with a
  graph or a `.git`.
- **Section**: a heading of a document and its text up to the next heading.

## Checks

`cargo test --workspace --locked` runs the tests named on each page, and CI
runs it on Linux, macOS, and Windows. `cargo test -p checks` tests the
repository itself, these pages included: every link between documents must
lead somewhere. `cargo run --release --locked -p accuracy -- run --check`
measures the graph against compilers ([graph.md](graph.md)).
