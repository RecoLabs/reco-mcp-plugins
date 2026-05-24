# reco-config

Troubleshoot or reconfigure the Reco MCP server in Cursor. Use when the domain needs to change, authentication fails, or the server was previously configured but is not responding.

---

## When to use

- User says "change my Reco domain", "switch Reco environment", "my Reco API key expired", "Reco MCP is not connecting", or "reconfigure Reco".
- Previously working Reco tools return connection or authentication errors.
- User wants to point to a different Reco tenant.

---

## Diagnostic steps

### 1. Identify the config location

Check both locations and confirm which is active:
- **Global**: `~/.cursor/mcp.json`
- **Project**: `.cursor/mcp.json` in the current workspace root

If both exist, the project-level config takes precedence for that workspace.

### 2. Verify the domain

Read the active config file and confirm the default value in `${RECO_MCP_DOMAIN:-<value>}` matches the user's tenant domain. The expected format is `<tenant>.reco.ai`.

To change the domain, replace only the default value:

Before:
```
${RECO_MCP_DOMAIN:-oldvalue}
```

After:
```
${RECO_MCP_DOMAIN:-yourcompany.reco.ai}
```

### 3. Re-authenticate

If the domain is correct but calls return 401:
1. Open Reco → **Settings** → **API Keys**
2. Revoke the old key if compromised, or generate a new one
3. Delete the `mcp-remote` credential cache: `rm -rf ~/.mcp-remote/`
4. Restart Cursor — `mcp-remote` will prompt for the new key

### 4. Test connectivity

After any config change, restart Cursor and verify with:

```
list_apps with filter: limit eq 1
```

A successful response confirms the server is operational.
