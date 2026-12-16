# Symweave

A graph of a codebase and its documents, in Rust. Read `CONTRIBUTING.md`
first: it has the layout, the checks to run before you push, and the
conventions.

What the program must do, where its behavior is described, and what checks
it: [docs/spec/](docs/spec/README.md), one page per part. A change of
behavior edits its page there, and the user documents in `docs/`, in the
same commit; what isn't done yet goes under the page's "Gaps", never in
the present tense.

- Nodes come from parsing only, never from a model: the same files give the
  same nodes. A model only adds links between existing nodes; its answer is
  checked and stored under the hash of the section's text.
- Each language comes with a test: a sample of code and the graph it must
  give.
- User-facing text is plain American English: short, direct, no exclamation
  marks. `README.ru.md` mirrors `README.md`; change both in the same commit.
- Commits carry no co-author lines and no tool signatures.
