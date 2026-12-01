# Projects between Windows and CachyOS

`clone-projects-linux.sh` lists the non-archived repositories of the account authenticated with GitHub CLI and clones each into its own folder. If the branch `sync/cachyos-2026-09-30` exists, it checks it out automatically. The `agent-workstation` configuration repository is skipped because it was already cloned to run the script.

The script does not overwrite existing folders or pull changes into them. If a new project appears on GitHub later, run it again; already cloned projects are skipped. To pick another batch of sync branches, set `SYNC_BRANCH` before running it.

## Daily routine

In the project you are going to work on:

```bash
git status --short
git pull --ff-only
# Edit and run the project's checks.
git add -p
git diff --cached
git commit -m "Describe the change"
git push
```

Finish with the `push` before starting the other machine. There, start with `git pull --ff-only`. Uncommitted changes, ignored files, caches, credentials and local builds do not travel with Git. Configure secrets and dependencies per machine using each project's examples and documentation.

The `sync/cachyos-2026-09-30` branches are private snapshots of the work in progress on Windows when the migration was prepared. They are not a tested release and are not merged into `main` automatically. Some projects can only be fully built or tested on Windows; on Linux you can work on the shared code and run the checks each stack supports.
