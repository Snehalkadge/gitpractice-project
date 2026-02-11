
# Guided Exercises

## 1) Inspect the repo
- `git log --oneline --graph --decorate --all`
- `git branch -a`
- `git tag`

## 2) Rebase practice
- `git checkout feature/use-formal`
- `git rebase main`
- Resolve any conflicts (if appear), then `git rebase --continue`

## 3) Merge practice (expect a conflict)
- `git checkout feature/greet-formal`
- `git merge main`
- Open conflicted files under `src/` and resolve
- `git add .` then `git commit`

## 4) Cherry-pick a hotfix
- `git checkout main`
- `git cherry-pick hotfix/fix-subtract`
- Verify `subtract` is now correct

## 5) Stash workflow
- Make edits in `src/index.js`
- `git stash push -m "wip edits"`
- Switch branches, then come back and `git stash pop`

## 6) Revert vs Reset
- Create a throwaway commit on `main` (edit README and commit)
- Undo with `git revert <sha>` (safe on shared branches)
- Experiment with `git reset --soft` and `--hard` on a local feature branch

## 7) Tagging and releases
- Create a new tag: `git tag -a v0.2.0 -m "v0.2.0"`
- List tags: `git tag -n`

## 8) Bisect (optional)
- Introduce a fake bug in `add()` then use `git bisect` to find the bad commit.
