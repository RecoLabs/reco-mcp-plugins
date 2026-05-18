# /reco-setup

First-time setup for the Reco MCP server in Claude Code.

Run this command when: Reco is not yet configured, tools are missing, or you get a connection error on first use.

---

## Setup steps

### 1. Locate the MCP config

Claude Code reads MCP servers from `.mcp.json` in your project root (or your home directory).

If a `.mcp.json` doesn't exist in your project, create one with:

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

### 2. Set your tenant domain

Replace `<your-tenant-domain>` with your Reco domain. It looks like `yourcompany.reco.ai`.

You can also export it as an environment variable before starting Claude Code:

```bash
export RECO_MCP_DOMAIN=yourcompany.reco.ai
```

### 3. Generate an API key

In Reco: **Settings** → **API Keys** → **Generate API key**.

Copy the key — it is only shown once. `mcp-remote` will prompt for it on first connection.

### 4. Verify

Restart Claude Code and confirm the `reco` MCP server appears as connected. Then verify:

> "List my apps with limit 1"

If results return, you're connected. If not, run `/reco-config` to troubleshoot.
