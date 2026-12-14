---
name: clnrepo
description: Audits and cleans up a git repository. Finds stale worktrees and branches, uncommitted work and leftover processes, and checks the Markdown files and default prompts (CLAUDE.md, rules, skill descriptions) for drift and duplication. Removes what is provably safe and asks about the rest. Use when the user types /clnrepo, or asks to clean up the repo, worktrees or branches.
---

# /clnrepo: audit and clean up the repo

Survey first and change nothing until step 3.

- The main checkout is the user's. Don't edit, commit, stash or check out anything in it. List its stashes, never drop them.
- Keep your own worktree, any worktree a running session or scheduled job uses, and any the project's docs call long-lived.
- Ask before anything that can lose work or reaches the remote.

## 1. Survey (read-only)

```sh
git fetch -q --prune origin
base=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null || echo origin/main)
git worktree list --porcelain | sed -n 's/^worktree //p' | while IFS= read -r w; do
  h=$(git -C "$w" rev-parse HEAD); n=$(git -C "$w" status --porcelain | wc -l | tr -d ' ')
  if git merge-base --is-ancestor "$h" "$base"; then m=merged
  else m="ahead $(git rev-list --count "$base..$h"), unique $(git cherry "$base" "$h" | grep -c '^+')"; fi
  echo "$w | dirty=$n | $m | $(git -C "$w" log -1 --format=%cr)"
done
git branch -vv; git branch -r; git stash list
```

- `unique 0` means the commits are already on the base branch as the same patches. A squash merge doesn't show up that way: check the branch's pull request (`gh pr list --state merged --head <branch>`).
- With submodules, check their status, branches and stashes in every worktree too.
- In use: `ListAgents` when available, and processes holding a worktree (`lsof +D <dir>`, or `lsof -n | grep <dir>` for a big one).
- For a dirty worktree, read the diff and check whether the base branch already has it.

## 2. Sort into three groups

| Group | What | Action |
|---|---|---|
| Safe | Clean worktree whose branch is merged; merged branch with no worktree; untracked build output | Remove without asking |
| Ask | Uncommitted or unmerged work; a process still running in it; any remote branch; old stashes | One question with every item, what it holds and a recommended action |
| Keep | Main checkout, your own worktree, worktrees in use | Leave |

Before removing a worktree with uncommitted work, save it as a `WIP: unfinished, not tested` commit on its own branch, or as a patch. Stop a leftover process only after the user agrees.

## 3. Clean up

```sh
git worktree remove <dir>          # refuses if dirty; --force only for submodules or build output you checked
git branch -d <branch>             # -D only when you showed its work is on the base branch
git push origin --delete <branch>  # only after a yes
git worktree prune
```

Stage WIP files by name, never with `-A`.

## 4. Markdown and default prompts

Every session loads CLAUDE.md, the rules files and every skill's `description`, so keep them short:
- Each rule says what to do, where, or which command to run. No "use best practices".
- No duplicates and no contradictions between the files.
- Nothing temporary in CLAUDE.md. Detail goes in a doc that is read on demand.
- Rules say what to do now. Their history is in git.

Also look for broken relative links, docs nothing references, and status docs that grew into a history. Ask before deleting a doc.

## 5. Report

What was removed and the disk freed, what was saved and where, what stays and why, what waits on the user. If something piled up again, name the cause.
