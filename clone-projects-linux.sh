#!/usr/bin/env bash
set -euo pipefail

command -v git >/dev/null || { echo 'Install Git first.' >&2; exit 1; }
command -v gh >/dev/null || { echo 'Install GitHub CLI (gh) first.' >&2; exit 1; }
gh auth status --hostname github.com >/dev/null 2>&1 || {
  echo 'Sign in to GitHub: gh auth login' >&2
  exit 1
}

owner="${GH_OWNER:-$(gh api user --jq .login)}"
root="${PROJECTS_ROOT:-$HOME/Projects/GitHub}"
sync_branch="${SYNC_BRANCH:-sync/cachyos-2026-09-30}"
mkdir -p "$root"

if git lfs version >/dev/null 2>&1; then
  git lfs install >/dev/null
else
  echo 'Git LFS is not installed. Install it before cloning projects with LFS models or binaries.' >&2
  exit 1
fi

mapfile -t repositories < <(
  gh repo list "$owner" --no-archived --limit 1000 --json nameWithOwner --jq '.[].nameWithOwner'
)
if (( ${#repositories[@]} == 0 )); then
  echo "No repositories found for $owner." >&2
  exit 1
fi

cloned=0
skipped=0
failed=0
for repository in "${repositories[@]}"; do
  name="${repository##*/}"
  if [[ "$name" == agent-workstation ]]; then continue; fi
  target="$root/$name"
  if [[ -e "$target" ]]; then
    echo "EXISTS $target — left untouched"
    ((skipped += 1))
    continue
  fi

  echo "CLONING $repository"
  if ! gh repo clone "$repository" "$target"; then
    echo "ERROR cloning $repository" >&2
    ((failed += 1))
    continue
  fi
  ((cloned += 1))

  if git -C "$target" show-ref --verify --quiet "refs/remotes/origin/$sync_branch"; then
    if git -C "$target" switch --track -c "$sync_branch" "origin/$sync_branch"; then
      echo "BRANCH $repository → $sync_branch"
    else
      echo "ERROR switching to $sync_branch in $repository" >&2
      ((failed += 1))
    fi
  fi
done

echo "Cloned: $cloned; existing: $skipped; failed: $failed. Target: $root"
(( failed == 0 ))
