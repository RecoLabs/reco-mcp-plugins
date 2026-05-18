# reco-setup

First-time initialization of the Reco MCP server in Cursor. Run this skill when the user wants to connect Reco for the first time, when `RECO_MCP_DOMAIN` is not set, or when Reco tools return connection errors.

---

## When to use

- User says "set up Reco", "connect to Reco", "install the Reco plugin", or "configure Reco MCP".
- `reco` tools are missing from the tool list.
- Any Reco tool call fails with a connection or authentication error.

---

## Setup procedure

### Step 1 — Verify the MCP config exists

Check whether `~/.cursor/mcp.json` (global) or `.cursor/mcp.json` (project) contains a `reco` server entry.

If neither exists, guide the user to add the following block to `~/.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "reco": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://${RECO_MCP_DOMAIN}/mcp"],
      "env": {
        "RECO_MCP_DOMAIN": "<your-tenant-domain>"
      }
    }
  }
}
```

### Step 2 — Get the tenant domain

Ask the user: "What is your Reco tenant domain? It looks like `yourcompany.reco.ai`."

Replace `<your-tenant-domain>` with the value they provide. The domain format is `<tenant>.reco.ai`.

### Step 3 — Get an API key

Direct the user to generate an API key in Reco:
1. Open Reco → **Settings** → **API Keys**
2. Click **Generate API key**
3. Copy the key — it will not be shown again

The MCP connection uses this key as a Bearer token. `mcp-remote` will prompt for it on first connection.

### Step 4 — Restart Cursor

Tell the user to restart Cursor (or reload the MCP server via the Cursor MCP panel) for the config to take effect.

### Step 5 — Verify

After restart, confirm the `reco` server appears in the Cursor MCP panel (green/connected). Then verify by calling:

```
list_apps with filter: limit eq 1
```

If results return, setup is complete. If an error occurs, run the `reco-config` skill to troubleshoot.
