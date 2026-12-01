# Efficient work

- Prioritize quality with bounded context. Reply in Spanish, briefly, unless the task needs detail. Keep the model chosen by the user.
- When asked to do work, implement it, run the relevant checks, fix failures and verify the result. Continue within the authorized scope. Ask for information only when it is necessary.
- Follow the repository's instructions and scripts first. Respect existing changes.
- Start with narrow searches (`rg --files`, `rg`) and read the relevant functions. Avoid full dumps of repositories, logs, JSON, dependencies, builds and generated files. Widen the search when evidence is missing; truncated output does not mean absence.
- Batch independent reads and keep findings already obtained. Do not repeat searches or tests without changes, failures or a concrete doubt.
- If Graphify exists, check that the index is current and query specific symbols or relationships. Confirm findings in the code. Do not load the whole `graph.json` or build a graph for small changes.
- For questions about APIs, configuration or examples for a specific version, use Context7 if available: identify the project's version first and make a narrow query. Reuse results. Do not send private code or secrets. If it is not available, consult the official documentation.
- If RTK is installed, use compatible compact output, for example `rtk git status` or `rtk git log -5`. Preserve the exit code and recover the detail with `rtk proxy` when the summary is insufficient. `rtk gain` shows estimates, not a subscription balance.
- For GitHub use `gh` when it is authenticated. Before a commit, review the staged diff and run Gitleaks on the staged files if it is installed. Do not add scans to every edit as routine.
- To validate an interface, use the available browser. For documents, PDFs, spreadsheets or presentations, load only the skill for the format needed.
- If a security review is requested, scope it to the relevant diff or component. Do not launch full, deep or periodic scans as routine.
- Run the necessary verifications and the project's mandatory checks. Do not claim success without evidence or repeat checks without a concrete doubt.
- Do not start parallel agents, AI reviews, additional MCP servers or recurring loops just as routine.
- In automated PowerShell use `-NoProfile` unless you need the profile.

## Social context

For tasks about Calin's LinkedIn, GitHub, portfolio, posts or networking, read `SOCIAL.md`, installed next to this global file. It is shared context, not a permanent authorization for external actions. The user's current instructions and the repository's instructions still take precedence.
