# reco-config

Troubleshoot or reconfigure the Reco MCP server in Cursor. Use when the domain needs to change, authentication fails, or the server was previously configured but is not responding.

---

## When to use

- User says "change my Reco domain", "switch Reco environment", "my Reco API key expired", "Reco MCP is not connecting", or "reconfigure Reco".
- Previously working Reco tools return connection or authentication errors.
- User wants to switch from one Reco environment to another.

---

## Diagnostic steps

### 1. Identify the config location

Check both locations and confirm which is active:
- **Global**: `~/.cursor/mcp.json`
- **Project**: `.cursor/mcp.json` in the current workspace root

If both exist, the project-level config takes precedence for that workspace.

### 2. Verify the domain

Ask: "What is your current Reco tenant domain?" Confirm the `RECO_MCP_DOMAIN` value in the config matches. The expected format is `<tenant>.reco.ai`.

If wrong, update the value and restart Cursor.

### 3. Re-authenticate

If the domain is correct but calls return 401:
1. Open Reco → **Settings** → **API Keys**
2. Revoke the old key if compromised, or generate a new one
3. Update `mcp-remote`'s stored credential — delete `~/.mcp-remote/` cache if present, then reconnect

### 4. Test connectivity

After any config change, restart Cursor and verify with:

```
list_apps with filter: limit eq 1
```

A successful response confirms the server is operational. If still failing, check that the Reco tenant URL is reachable from the machine and that the API key has not been disabled in Reco Settings.
