# Reco MCP Plugins

MCP (Model Context Protocol) plugins for connecting Claude Code and Cursor to the [Reco](https://reco.ai) SaaS security platform.

## Structure

```
├── claude/   — Claude Code plugin
└── cursor/   — Cursor plugin
```

Both plugins connect to the same Reco MCP server. Set `RECO_MCP_DOMAIN` to your tenant domain (e.g. `yourcompany.reco.ai`) before installing.

## Installation

### Claude Code

Copy the `claude/` directory contents into your project root (or `~/.claude/` for global install), then set:

```bash
export RECO_MCP_DOMAIN=yourcompany.reco.ai
```

### Cursor

Copy the `cursor/` directory contents into your project root (or `~/.cursor/` for global install), then set:

```bash
export RECO_MCP_DOMAIN=yourcompany.reco.ai
```

## Requirements

- A Reco tenant with MCP enabled
- An API key or OAuth session from your Reco tenant
