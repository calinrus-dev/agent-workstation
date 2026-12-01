---
name: local-dev-tools
description: Use the local GitHub, structural search and secret detection tools when preparing a commit, working with PRs or searching for code patterns that a text search does not handle well.
---

# Local tools

Install ast-grep, gh and Gitleaks on each system when you need them. Check
the executables with `Get-Command` in PowerShell or `command -v` on Linux.

## Search by structure

For syntactic shapes (calls, components, imports), see the help for
`ast-grep run`. PowerShell example: `ast-grep run --lang ts --pattern 'console.log($$$ARGS)' src`.
Use single quotes so PowerShell does not expand the metavariables.
Narrow folders and language; for literal text use rg. Do not apply mass rewrites
without reviewing their matches. Verify changes with the project's tools.

## Preparing Git changes

- Inspect your own diff and keep other people's changes. Do not commit, push or
  publish just because the tool is installed: follow the specific request.
- When preparing a commit, if there is staged content, run
  `gitleaks git --pre-commit --staged --redact --no-banner` from the root.
  Exit code 1 means findings; other errors are not a clean scan.
  Do not print secrets or disable rules to get a green result.
- Respect local hooks and checks. Do not add global Git hooks that replace them.
- Use `gh auth status` when you need GitHub; if there is no session, ask the user
  to authenticate with `gh auth login`. Never copy credentials from other applications.
- For PRs and CI, look only at the relevant diff, checks and logs. Do not run recurring
  polling or AI reviews unless the task requires it.

Shell aliases such as `cproj`, `groot` or `agide` are local profile tweaks;
do not assume them on another machine.
