---
name: graphify-local
description: Explore dependencies and cross-module impact with local Graphify, or map a new repository. Use it for cross-cutting code navigation; for a small change in a known file, a direct read is enough.
---

# Graphify local

Graphify is installed per machine. Before using it, check `graphify --version`
and that the executable is on PATH. On Windows you can locate it with
`Get-Command graphify`; on Linux, with `command -v graphify`.

## Existing integrations

Follow AGENTS.md and the project's commands first. If the repository already
integrates Graphify through its own scripts, keep its freshness checks and its
pinned environment. Do not replace that integration.

## Other repositories

- For cross-cutting exploration, reuse a current graph. If none exists,
  prepare `.graphifyignore` respecting existing content: exclude dependencies,
  builds, graphify-out, binaries, logs, historical documents, .env files,
  keys and certificates. Product code must stay included.
- Keep `graphify-out/` out of version control; in Git you can add
  `/graphify-out/` to `.git/info/exclude`, keeping its other lines.
- Build from the root with `graphify extract . --code-only --max-workers 4`.
  If you need communities, use `graphify cluster-only . --no-label --no-viz`.
  Those options keep code indexing local, with no LLM calls.
  Do not enable semantic extraction, AI labeling, watch or publishing as routine.
- Query with `graphify query "symbol or relationship" --budget 1800`, `explain`,
  `affected` or `path`. Do not load the whole JSON. If the output is truncated, narrow
  the query; raise the budget only if necessary evidence is missing.
- Open the functions and tests found. The graph can miss dynamic
  relationships; distinguish extracted from inferred relationships and verify in the code.
- Check for relevant changes made after indexing before trusting it.
  If you cannot establish that it is current, rebuild with the local command above
  or use rg and direct reads. After modifying indexed code, update it when
  needed for the next query; always respect the repository's checks.

In empty folders, code-free documentation or small changes, use a narrow
search. You do not need to generate a graph to comply with this skill.
