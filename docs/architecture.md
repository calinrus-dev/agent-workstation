# What is synced

| Layer | Shared source | Target |
| --- | --- | --- |
| Instructions | `guidance.md` | `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md`, `~/.gemini/GEMINI.md` |
| Personal skills | `skills/` | Each client's global directories |
| Codex model | `defaults.env` | Top-level keys of `~/.codex/config.toml` on Linux |
| Context7 | Linux installer | Codex, Claude Code and Antigravity, each with its own schema |
| RTK | Binary installed per machine | Codex and Claude Code hooks; in Antigravity, a per-project rule |

Authentication files, permissions, history, caches, databases, executable paths and plugin-generated configuration are not synced. Previous copies are kept locally, outside the repository.

## Context-saving criteria

1. Keep global instructions short and stable. Repository details live in its `AGENTS.md`, `CLAUDE.md` or `GEMINI.md`.
2. Add skills only for reused workflows. The full content is read when needed; too many global descriptions also take up context.
3. Keep global MCP servers to the essentials. Each server exposes tools and can add context load; project-specific MCP servers belong in that project.
4. Use RTK on compatible commands and recover the full output when it is needed to debug or verify. A tool's advertised savings percentage does not guarantee quota savings.
5. Match reasoning effort to the work. `high` is kept for Codex because it is the current preference; `xhigh` is reserved for problems that justify it. Availability of `gpt-6.1-sol` in Codex is checked on each install.

## Sources

- [GPT-6.1 Sol model](https://developers.openai.com/api/docs/models/gpt-6.1-sol) and [OpenAI docs MCP](https://developers.openai.com/learn/docs-mcp)
- [Claude Code MCP](https://code.claude.com/docs/en/mcp)
- Antigravity [rules](https://antigravity.google/docs/rules/), [skills](https://antigravity.google/docs/skills) and [MCP](https://antigravity.google/docs/mcp)
- [Rust Token Killer](https://github.com/rtk-ai/rtk)
