# Day 9 – Git Branching and Merging

**Name:** Clementina
**Task:** Linux Internship, Day 9

## Objective

To practise creating branches, comparing changes, merging branches and resolving a merge conflict.

## Files

| File | Purpose |
|---|---|
| `README.md` | Explains this task |
| `greeting.txt` | Used to create and resolve a conflict |
| `about.txt` | Added in `feature/about` |
| `contact.txt` | Added in `feature/contact` |

## Branches

| Branch | Work done | Merge type |
|---|---|---|
| `main` | Primary branch | Receives the merges |
| `feature/about` | Added `about.txt` | Fast-forward |
| `feature/greeting` | Changed the greeting | Merge with conflict |
| `feature/contact` | Added `contact.txt` | `--no-ff` merge |

## Steps

### 1. Setup and first branch

```bash
git init -b main                      # start the repository
git add .                             # stage the files
git commit -m "Initial commit"        # save the first snapshot
git switch -c feature/about           # create a branch and move to it
git add about.txt                     # stage the new file
git commit -m "Add about page"        # save it on the branch
```

### 2. Compare before merging

```bash
git switch main                       # go to main
git log --oneline main..feature/about # commits main does not have
git diff main...feature/about         # lines changed on the branch
```

### 3. Fast-forward merge

```bash
git merge feature/about               # move main forward
```

`main` had no new commits of its own, so Git did not need a merge commit.

### 4. Merge conflict

`greeting.txt` was changed differently on `main` and `feature/greeting`.

```bash
git merge feature/greeting            # reports a conflict
nano greeting.txt                     # edit the text and remove the markers
git add greeting.txt                  # mark as resolved
git commit -m "Merge feature/greeting and resolve conflict"
```

Final content of `greeting.txt`:

```text
Hello from main and the feature branch!
```

### 5. Reviewed merge

```bash
git diff main...feature/contact       # review the change
git switch main                       # go to main
git merge --no-ff feature/contact -m "Merge feature/contact after review"
```

`--no-ff` creates a merge commit even when a fast-forward is possible.

### 6. Verify

```bash
git branch -v                         # branches and latest commits
git log --oneline --graph --all       # history graph
git status                            # check for uncommitted work
```

## Screenshots

| No. | Shows |
|---|---|
| 1 | Branch list |
| 2 | Difference between branches |
| 3 | Fast-forward merge |
| 4 | Conflict message |
| 5 | Conflict markers |
| 6 | Resolved conflict and merge commit |
| 7 | Final commit graph |
| 8 | Final repository status |

## What I learned

- A branch lets me work without changing `main` directly.
- `git diff` lets me review changes before merging.
- A conflict happens when Git cannot combine changes by itself.
- To resolve it, I edit the file, stage it and commit.

