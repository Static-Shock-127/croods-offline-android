# Git workflow

## See what changed
```
git log --oneline            # one line per change (the short code is the commit id)
git show <id>                # what one change did
git diff <id1> <id2>         # difference between two points
```

## Apply a change someone made (Copilot or a person)
Changes arrive as a **pull request (PR)** on GitHub.
1. Open the PR, read "Files changed". Be careful with `patches/*.lua` and `src/`: they run inside the game.
2. Click **Merge pull request** (or "Squash and merge" to keep history short).
3. On your computer: `git pull`.
4. Raise `NEW_VCODE` in `build_phone.py` by 10, build, install over the old version, test on the phone.

Take just one commit from another branch: `git cherry-pick <id>`.

## Undo a change
```
git revert <id>              # makes a new commit that undoes <id>; safe, keeps history
```
Never use `git reset --hard` or force-push on `main` unless you know exactly why.

## Normal development
```
git switch -c my-change      # new branch
# edit, build, test on the phone
git add -A && git commit -m "Short description of what and why"
git push -u origin my-change # then open a pull request on GitHub
```

## Releasing
1. Raise `NEW_VCODE`, add a line to `CHANGELOG.md`.
2. Build, install, test.
3. `git tag v22 && git push --tags` (use the version number from the changelog).

## Never commit
`*.keystore`, `*.apk`, the original game, or anything from Rovio/DreamWorks. `.gitignore` blocks the common cases; check `git status` before every commit.
