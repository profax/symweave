# Documents

Behavior: [Documents](../graph.md#documents) in the graph,
[link-docs](../commands.md#link-docs), and the `sections_to_link` and
`link_sections` tools of [the MCP server](../commands.md#mcp).

## Requirements

- Each Markdown heading is a node, nested as the headings are, and named by
  its file and the anchor GitHub gives it.
- A link to a file or a heading of the project gives a `links` link. Text in
  backticks that names a file or exactly one definition gives a `mentions`
  link. A plain word gives none.
- A model only adds `about` links between nodes that already exist. Each
  answer is checked: every file must be in the project, and a name must fit
  exactly one node. A wrong answer is dropped, and the section is asked
  again on the next run.
- An answer is kept under the hash of its section's text, so an unchanged
  section isn't asked again.
- `link-docs` runs the user's own `claude` in a new folder with no tools,
  settings, hooks, or MCP servers, so nothing written in a document can make
  the model act. On Linux and macOS, only the user can open that folder.
- Only sections of Markdown documents and the list of the project's files
  are sent. Code files never are.
- An agent other than Claude Code can link sections in its own session
  through the MCP server, with the same checks.

## Checks

- `symweave/tests/about.rs`: sections, answers that become links or are
  dropped, sections asked again, an `about.json` that can't be read or sits
  behind a link, two runs at once, failed calls, the folder a call runs in,
  and `--dry-run`.
- `symweave/tests/languages.rs`: `markdown`, `a_query_finds_a_heading`.
- `symweave/tests/mcp.rs`: `an_agent_links_the_sections_it_is_given`,
  `an_answer_that_keeps_nothing_says_what_still_waits`,
  `sections_to_link_fails_when_the_answers_cant_be_read`.

## Gaps

None known.
