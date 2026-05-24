# Reco MCP Plugins

MCP (Model Context Protocol) plugins for connecting Claude Code and Cursor to the [Reco](https://reco.ai) SaaS security platform.

## Structure

```
├── claude/   — Claude Code plugin
└── cursor/   — Cursor plugin
```

Both plugins connect to the same Reco MCP server and configure themselves on first use — no manual environment variable setup required.

## Installation

### Claude Code

Install from the [Claude Code plugin directory](https://claude.ai/settings/plugins), or copy the `claude/` directory into your project root (or `~/.claude/` for a global install).

On first use, run `/reco-setup` — Claude will ask for your tenant domain (e.g. `yourcompany.reco.ai`) and configure the MCP server automatically.

### Cursor

Install from the [Cursor Marketplace](https://cursor.com/marketplace), or copy the `cursor/` directory into your project root (or `~/.cursor/` for a global install).

On first use, invoke the `reco-setup` skill — Cursor will prompt for your tenant domain and configure the connection.

## Requirements

- A Reco tenant with MCP enabled
- An API key from your Reco tenant (Settings → API Keys)
