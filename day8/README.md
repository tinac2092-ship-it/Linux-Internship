# Day 8: Git and GitHub Fundamentals

This folder contains my notes and practice files for Day 8 of the Linux learning series. Today's focus was using Git to track changes, organise files and push work to GitHub.

## Learning Objectives

By the end of Day 8, I should be able to:

- Initialise a Git repository and check its state
- Stage and commit changes with clear messages
- Review history with `git log`
- Move and rename files while keeping history
- Exclude files from tracking with `.gitignore`
- Connect a local repository to GitHub and push changes

## Folder Contents

| File | Purpose |
|------|---------|
| `a.txt` | Practice file used to try staging and committing |
| `b.txt` | Second practice file used to try tracking multiple files |
| `hello.txt` | Practice file used to try moving files into a folder |
| `.gitignore` | Rules for files Git should not track (kept at the repository root) |

## Prerequisites

- Git installed (`git --version` should print a version)
- A GitHub account and a repository to push to
- Basic Linux command-line skills from Days 1 to 7

## Commands Covered

### 1. Set up Git (one time)

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

### 2. Create or clone a repository

```bash
git init                      # start a new repository in the current folder
git clone <repository-url>    # copy an existing repository
```

### 3. Check status

```bash
git status
```

Shows which files are untracked, modified or staged.

### 4. Stage and commit

```bash
git add a.txt                 # stage one file
git add .                     # stage everything in the current folder
git commit -m "Add a.txt"     # save the staged changes with a message
```

Good commit messages are short and say what changed, for example `Add a.txt` or `Add gitignore rules`.

### 5. View history

```bash
git log
git log --oneline
git log --stat
```

### 6. Move and rename files

```bash
mkdir -p day8
git mv a.txt b.txt hello.txt day8/
git commit -m "Move Day 8 files into day8 folder"
```

`git mv` moves the file and stages the change in one step, so Git keeps the file's history.

### 7. Ignore files with `.gitignore`

The file must be named `.gitignore` (leading dot, no other spelling) and normally sits at the repository root.

Example rules:

```
*.log
*.tmp

*.swp
.DS_Store
.env
```

Notes:

- Rules only affect files that are not yet tracked.
- To stop tracking a file that was already committed, without deleting it from disk:

  ```bash
  git rm --cached <filename>
  git commit -m "Stop tracking <filename>"
  ```

- To check which rule ignores a file:

  ```bash
  git check-ignore -v <filename>
  ```

### 8. Push to GitHub

```bash
git remote add origin <repository-url>   # only needed once
git branch -M main
git push -u origin main                  # first push
git push                                 # later pushes
```

## Troubleshooting

| Problem | Likely cause | Fix |
|---------|--------------|-----|
| Files still at the root after a "move" commit | Commit not pushed, wrong branch, or files moved in the wrong directory | Run `git status`, `git branch` and `git log --stat -3`, then `git push` |
| Folder does not appear on GitHub | The folder is empty (Git does not track empty folders) | Add at least one file to it |
| A file is still tracked after adding it to `.gitignore` | It was committed before the rule was added | Use `git rm --cached <filename>` |
| `git push` is rejected | Remote has commits you do not have locally | Run `git pull --rebase`, then push again |

## Quick Reference

| Command | What it does |
|---------|--------------|
| `git status` | Show the working tree state |
| `git add <file>` | Stage a file |
| `git commit -m "msg"` | Save staged changes |
| `git log --oneline` | Compact history |
| `git mv <src> <dst>` | Move or rename a tracked file |
| `git push` | Upload commits to GitHub |
| `git pull` | Download and merge remote commits |

## Key Takeaways

- Commit small, focused changes with clear messages.
- Use `git mv` instead of moving files by hand so history is preserved.
- Keep `.gitignore` at the root and add rules before committing unwanted files.
- Always run `git status` before committing and pushing.
