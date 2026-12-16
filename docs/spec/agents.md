# Agents

Behavior: [Agents](../agents.md).

## Requirements

- `symweave install` connects every supported agent it finds: Claude Code,
  Antigravity, Codex, Gemini CLI, and Cursor. It skips the ones that aren't
  there and names an agent that refuses. A second run changes nothing.
- `symweave uninstall` takes back what `install` did.
- An agent asks the graph before it searches files. Claude Code is told
  about the graph when a session starts and reminded the first time it, or
  a subagent, searches the code. Antigravity is told when a session starts.
- When a Claude Code session starts in a project, the graph is brought up
  to date in the background. In Antigravity, which runs hooks one at a
  time, the first question builds it. Both agents are told which files the
  last build left unread.
- `install` keeps the rest of each agent's settings as they were. A settings
  file is never left half-written, and a link stays a link.
- Agents get the program's full path, so an agent started outside a shell
  finds it too.

## Checks

- `symweave/tests/install.rs`: each agent connected and disconnected,
  refusals, settings kept, Antigravity's plugin and the tools it may call
  without asking, and the warning when `symweave` isn't on `PATH`.
- `symweave/tests/hook.rs`: when the agent is told and reminded, outside a
  project, Antigravity's form, and that every hook of the plugin is a
  command the program runs.
- `symweave/tests/former.rs`: the agents loomgraph was connected to are
  moved to Symweave, and no others.

## Gaps

- Nothing tells Codex, Gemini CLI, or Cursor to ask the graph before they
  search. They see only the MCP server's tools.
- Antigravity gets no reminder at its first search, since a hook that runs
  before a tool can only allow or refuse it there.
