# Nugen SDK toolkit

Instructions, skills and plugins for the Nugen API.

Get an API key at https://nugen.in/signup. Documentation: https://docs.nugen.in.

## Install

- Claude Code: `/plugin marketplace add nugen-in/agent-toolkit`, then `/plugin install nugen@nugen-plugins`
- Codex: `codex plugin marketplace add nugen-in/agent-toolkit`
- Cursor: add this repository as a plugin
- Gemini CLI: `gemini extensions install https://github.com/nugen-in/agent-toolkit`
- Other agents: point them at `AGENTS.md`
- CLI: `curl -fsSL https://raw.githubusercontent.com/nugen-in/agent-toolkit/main/install.sh | sh`

## Contents

- `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md`: instructions
- `llms.txt`: index for language models
- `skills/nugen/`: the skill
- `.mcp.json`: hosted MCP servers
- `install.sh`: installs the `nugen` CLI
- `.claude-plugin/`, `.cursor-plugin/`, `.codex-plugin/`, `gemini-extension.json`: plugin manifests
- `packages/vscode-extension/`: VS Code extension and its `.vsix` file

Version `2026.12.1`.
