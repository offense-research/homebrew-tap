# Offense Homebrew Tap

Official Homebrew tap for the [Offense](https://offense.sh) CLI (`offense`) and MCP server (`offense-mcp`).

## Install

```bash
brew install offense-research/tap/offense
```

## Quickstart

```bash
offense login
offense init
offense review --format agent
```

## Register MCP in Claude Code

```bash
claude mcp add offense -e OFFENSE_BASE_URL=https://app.offense.sh -e OFFENSE_MCP_TOOLSETS=core -- offense-mcp
```