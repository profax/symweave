# Answers

Behavior: [Commands in detail](../commands.md). `symweave help <command>`
lists the options.

## Requirements

- Every answer names a file and a line.
- `query` finds the code and the document sections a question is about.
  `explain` shows a definition, its code, and its links. `path` shows how
  two nodes connect, through calls first. `impact` lists what a change would
  touch, with tests and documents listed separately.
- An answer fits a budget of about 2,000 tokens by default and says what it
  left out. `--json` gives all of it.
- A name that fits several nodes or none gets its own exit code, and so does
  a `path` that finds no path ([Exit codes](../commands.md#exit-codes)).
- `view` writes the graph as one HTML file that opens offline and loads
  nothing from the network.
- `status` shows the size of the graph and the files the last build didn't
  read.
- `symweave mcp` is an MCP server on standard input and output whose tools
  answer the same as the commands. A call can name a project only inside the
  folder the server started in.

## Checks

- `symweave/tests/lookup.rs`: naming nodes, `explain`, `path`, `impact`,
  and the exit codes.
- `symweave/tests/languages.rs`: `a_query_finds_the_named_definition_first`,
  `code_ranks_above_a_heading_with_the_same_word`,
  `a_question_with_no_known_word_finds_nothing`, and the other `query`
  tests.
- `symweave/tests/passages.rs`: the text under a heading in a `query`
  answer.
- `symweave/tests/mcp.rs`: the handshake, the tools, the folders a call may
  name, and errors that leave the server running.
- `symweave/tests/view.rs`: `the_page_is_not_written_through_a_link_at_its_name`.
  The page's Content Security Policy (`symweave/src/view/mod.rs`) allows no
  source on the network.

## Gaps

- `impact` leaves out uses the graph couldn't resolve and types that code
  only names, as in a signature. Its answer tells the user to search for the
  name as well.
- No test opens the page that `view` writes and checks what it shows.
