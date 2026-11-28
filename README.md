# CodeGraph

Use [CodeGraph](https://github.com/colbymchenry/codegraph) in Claude Code, Codex, or Cursor to find symbols and trace calls in a Git checkout.
The plugin starts the CodeGraph MCP server and initializes the index when a session starts inside a Git worktree.
Both commands use `codegraph` from the client's `PATH` when available and `bun x @colbymchenry/codegraph` otherwise.

## Install

Use Git, a POSIX shell, and Bun 1.4.0 or later.
Put `codegraph` on the client's `PATH` to use an installed copy.
For the package fallback, put `node` on the client's `PATH` too.
Use Node.js 22.19+ on 22.x or 24.6+ on 24.x for system certificate support.

On native Windows, install Git for Windows.
Make the Git for Windows `bin` directory (usually `C:\Program Files\Git\bin`) available on the user PATH and restart your client.
From PowerShell, run `sh -c 'git --version && bun --version'` to check what the shell can find.
If `sh -c 'command -v codegraph'` finds no installed copy, check Node.js with `sh -c 'node --version'`.
For a client running inside WSL, install the tools in that distribution.

### Claude Code

```sh
claude plugin marketplace add ririnto/codegraph-plugin
claude plugin install codegraph-plugin@codegraph-plugin
```

### Codex

```sh
codex plugin marketplace add ririnto/codegraph-plugin
codex plugin add codegraph-plugin@codegraph-plugin
```

Trust the startup hook in Codex.
If you already use the `sinon` marketplace, install `codegraph-plugin@sinon` from it instead.
Start a new session in the repository you want to query.

### Cursor

In **Customize**, choose **From GitHub Repository** and enter `https://github.com/ririnto/codegraph-plugin`.
Select **CodeGraph**, choose **Install**, then open a new Agent conversation in your Git checkout.

For a local install, clone this repository into `~/.cursor/plugins/local/codegraph-plugin` and run **Developer: Reload Window**.

## Use the index

Ask your agent to find a symbol or its callers.
To check indexing progress, run the launcher from the checkout.
Replace the plugin path with the location of the installed plugin or a local copy.

```sh
bun --config="/path/to/codegraph-plugin/bunfig.toml" "/path/to/codegraph-plugin/mcp.ts" status
```

On startup, the plugin initializes the index in the background and adds `.codegraph` to Git’s local exclude file.
The MCP server keeps the index in sync.
If file watching is unavailable, initialization can install Git sync hooks.
Claude Code also initializes each linked worktree on entry.
When querying a worktree through an existing MCP connection, pass its root as `projectPath`.

Report vulnerabilities through [private vulnerability reporting](https://github.com/ririnto/codegraph-plugin/security/advisories/new).
