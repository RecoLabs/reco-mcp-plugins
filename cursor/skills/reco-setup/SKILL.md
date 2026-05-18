# reco-setup

First-time initialization of the Reco MCP server in Cursor. Run this skill when the user wants to connect Reco for the first time, when Reco tools are missing, or when tool calls return connection errors.

---

## When to use

- User says "set up Reco", "connect to Reco", "install the Reco plugin", or "configure Reco MCP".
- `reco` tools are missing from the tool list.
- Any Reco tool call fails with a connection or authentication error.

---

## Setup procedure

### Step 1 — Locate the MCP config file

Check whether `~/.cursor/mcp.json` (global) or `.cursor/mcp.json` (project) contains a `reco` server entry with the URL `https://${RECO_MCP_DOMAIN:-not-setup}/mcp`.

If neither exists, tell the user to copy `cursor/mcp.json` from the `reco-mcp-plugins` repo into `~/.cursor/mcp.json`.

### Step 2 — Ask for the tenant domain

Tell the user the Reco MCP server needs to be configured and ask: "What is your Reco tenant domain? It looks like `yourcompany.reco.ai`."

### Step 3 — Apply the domain

In the config file, replace the exact string `not-setup` with the domain the user provided:

Before:
```
${RECO_MCP_DOMAIN:-not-setup}
```

After (example):
```
${RECO_MCP_DOMAIN:-yourcompany.reco.ai}
```

Only change the default value — do not touch any other part of the file.

### Step 4 — Get an API key

Direct the user to generate an API key in Reco:
1. Open Reco → **Settings** → **API Keys**
2. Click **Generate API key**
3. Copy the key — it will not be shown again

The MCP connection uses this key as a Bearer token. `mcp-remote` will prompt for it on first connection.

### Step 5 — Restart Cursor

Tell the user to restart Cursor (or reload the window via Command Palette → "Developer: Reload Window") for the config to take effect.

### Step 6 — Verify

After restart, confirm the `reco` server appears in the Cursor MCP panel (green/connected). Then verify by calling:

```
list_apps with filter: limit eq 1
```

If results return, setup is complete. If an error occurs, run the `reco-config` skill to troubleshoot.
