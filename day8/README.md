Your current README is missing a few items from the official six-hour Day 8 plan, especially the **Git concepts,&#x20;**`git diff`**, four-commit requirement, practical lab, learning log, and evidence submission**.

I'll incorporate all of them into one complete README while keeping your existing practice files (`a.txt`, `b.txt`, `hello.txt`) and avoiding an unnecessary sample project.

# Day 8 — Git Foundations and Local Repositories

This folder contains my notes and practice files for Day 8 of the Linux learning series. Today's focus was understanding version control, tracking changes using Git, maintaining a clean local repository, and connecting the repository to GitHub.

## Learning Objectives

By the end of Day 8, I should be able to:

- Understand version control and why Git is used.
- Understand repositories, commits, working trees, staging areas, and Git history.
- Configure Git with `user.name` and `user.email`.
- Initialise a repository using `git init`.
- Check repository status using `git status`.
- Stage and commit changes using `git add` and `git commit`.
- Review commit history using `git log`.
- Compare file changes using `git diff`.
- Move and rename files using `git mv`.
- Exclude generated and private files using `.gitignore`.
- Understand the basic workflow of connecting a local repository to GitHub.

## 1. Git Fundamentals

### What is Version Control?

Version control is a system that records changes made to files over time. It helps developers track modifications, restore previous versions, and collaborate with others.

### Important Git Concepts

| Concept           | Meaning                                                               |
| ----------------- | --------------------------------------------------------------------- |
| Git               | A distributed version control system.                                 |
| Repository        | A location where Git stores project history and tracking information. |
| Working Tree      | The files and folders where we create or modify content.              |
| Staging Area      | A temporary area where changes are prepared before committing.        |
| Commit            | A saved snapshot of staged changes.                                   |
| Git History       | A record of previous commits and changes.                             |
| Local Repository  | A Git repository stored on the computer.                              |
| Remote Repository | A repository hosted online, such as GitHub.                           |

## 2. Configure Git

Git identity is configured so that commits record the author.

```
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

Check the configuration:

```
git config --global --list
```

The `--global` option applies the configuration to all repositories for the current user.

## 3. Initialise a Repository

Create a Git repository in the current directory.

```
git init
```

Git creates a hidden `.git` directory that stores repository information and history.

To check the repository status:

```
git status
```

To check whether Git is installed:

```
git --version
```

## 4. Working Tree and Staging Area

Git follows three important stages:

1. Working Directory – Create or modify files.
2. Staging Area – Select changes using `git add`.
3. Local Repository – Save changes using `git commit`.

### Stage files

```
git add a.txt
```

Stage multiple files:

```
git add a.txt b.txt
```

Stage all changes:

```
git add .
```

Check the staged changes:

```
git status
```

## 5. Commit Changes

A commit saves the staged changes in the local repository.

```
git commit -m "Add practice files"
```

A good commit message should be short and clearly describe the changes.

Examples:

```
git commit -m "Add Linux notes"
git commit -m "Update Git practice files"
git commit -m "Add gitignore rules"
git commit -m "Organise Day 8 files"
```

**Important:** Only staged changes are included in a commit.

## 6. View Git History

Git maintains a history of committed changes.

```
git log
```

Other useful options:

```
git log --oneline
git log --stat
git log -3
```

- `git log` – Displays detailed commit history.
- `git log --oneline` – Displays commits in a compact format.
- `git log --stat` – Shows files changed in each commit.
- `git log -3` – Shows the latest three commits.

## 7. Compare Changes Using git diff

`git diff` helps identify what has changed in files.

### View unstaged changes

```
git diff
```

Displays changes made in the working directory that have not been staged.

### View staged changes

```
git diff --staged
```

Displays changes that have been staged but not committed.

### Compare the latest two commits

```
git diff HEAD~1 HEAD
```

Displays differences between the latest commit and the previous commit.

**Remember:**

- `git status` tells us which files have changed.
- `git diff` shows exactly what changed inside those files.

## 8. Move and Rename Files

Git provides the `git mv` command to move or rename tracked files.

Create a folder:

```
mkdir -p day8
```

Move files into the folder:

```
git mv a.txt b.txt hello.txt day8/
```

Check the changes:

```
git status
```

Commit the changes:

```
git commit -m "Organise Day 8 practice files"
```

Git stages the move automatically. It can recognise renames by comparing file similarity when reviewing history.

## 9. Ignore Files Using .gitignore

`.gitignore` is a special file that tells Git which untracked files or patterns to ignore.

Create the file:

```
touch .gitignore
```

Example rules:

```
*.log
*.tmp
*.swp
.DS_Store
.env
```

Meaning:

- `*.log` – Ignore log files.
- `*.tmp` – Ignore temporary files.
- `*.swp` – Ignore swap files.
- `.DS_Store` – Ignore macOS system files.
- `.env` – Ignore environment files that may contain private information.

Check whether a file is ignored:

```
git check-ignore -v filename.log
```

**Important notes:**

- `.gitignore` normally stays at the repository root.
- Ignore rules apply to files that are not already tracked.
- Adding a tracked file to `.gitignore` does not automatically stop tracking it.

To stop tracking an already committed file without deleting it from the working directory:

```
git rm --cached filename
git commit -m "Stop tracking unwanted file"
```

## 10. Practical Lab — Version Control a Linux Project

For the Day 8 practical lab, use the existing Linux practice files rather than creating a separate sample project.

Practice the following:

1. Initialise or use the existing Git repository.
2. Configure Git username and email.
3. Create and modify practice files.
4. Check changes using `git status`.
5. Stage files using `git add`.
6. Compare changes using `git diff` and `git diff --staged`.
7. Save changes using `git commit`.
8. Review the history using `git log`.
9. Move and organise files using `git mv`.
10. Create `.gitignore` and test its rules.

### Daily Commit Requirement

The Day 8 deliverable requires at least four meaningful commits.

Example commit sequence:

| Commit | Description                      |
| ------ | -------------------------------- |
| 1      | Add initial practice files       |
| 2      | Update and modify practice files |
| 3      | Add `.gitignore` rules           |
| 4      | Organise Day 8 files             |

These are examples of meaningful changes. Each commit should represent an actual change, not repeated commits without a purpose.

Verify the commit history:

```
git log --oneline
```

## 11. Connect Local Repository to GitHub (Optional Remote Workflow)

Git is used locally, while GitHub hosts repositories online.

Add a remote repository:

```
git remote add origin <repository-url>
```

Check the remote:

```
git remote -v
```

Set the branch name:

```
git branch -M main
```

Push the first time:

```
git push -u origin main
```

For subsequent pushes:

```
git push
```

To download and integrate remote changes:

```
git pull
```

## 12. Troubleshooting

| Problem                                            | Possible reason                                     | Solution                                                            |
| -------------------------------------------------- | --------------------------------------------------- | ------------------------------------------------------------------- |
| Nothing to commit                                  | No new changes or all changes are already committed | Run `git status`                                                    |
| File is untracked                                  | File has not been added to Git                      | Run `git add filename`                                              |
| Changes are not included in commit                 | Changes were not staged                             | Run `git add .`                                                     |
| File is still tracked after adding to `.gitignore` | File was previously committed                       | Use `git rm --cached filename`                                      |
| Folder does not appear on GitHub                   | Git does not track empty folders                    | Add a file inside it                                                |
| Push is rejected                                   | Remote contains commits missing locally             | Review remote changes and use `git pull --rebase` where appropriate |

## 13. Learning Log and Review

At the end of Day 8, review the following:

- Understood the purpose of Git and version control.
- Learned the difference between the working tree, staging area, and local repository.
- Practised initialising repositories and checking their status.
- Practised staging and committing changes.
- Used `git log` to review commit history.
- Used `git diff` to compare file changes.
- Practised moving and organising files.
- Created `.gitignore` rules to exclude unwanted files.
- Understood the basic local-to-remote GitHub workflow.

## 14. Evidence and Submission Checklist

- Screenshot showing Git version and configuration.
- Screenshot showing repository initialisation and `git status`.
- Screenshot showing staging and committing changes.
- Screenshot showing `git diff` output.
- Screenshot showing Git commit history.
- Screenshot showing `.gitignore` rules.
- Screenshot showing the organised Day 8 folder.
- Verify at least four meaningful commits.
- Ensure all Day 8 notes and practice files are saved.

## 15. Quick Reference

| Command                        | Purpose                            |
| ------------------------------ | ---------------------------------- |
| `git --version`                | Check Git installation             |
| `git config --global --list`   | View Git configuration             |
| `git init`                     | Initialise a repository            |
| `git status`                   | Check repository status            |
| `git add filename`             | Stage a file                       |
| `git add .`                    | Stage all changes                  |
| `git commit -m "message"`      | Commit staged changes              |
| `git log`                      | View commit history                |
| `git log --oneline`            | Compact commit history             |
| `git diff`                     | View unstaged changes              |
| `git diff --staged`            | View staged changes                |
| `git mv old new`               | Move or rename a file              |
| `git check-ignore -v filename` | Check ignore rules                 |
| `git remote -v`                | View remote repositories           |
| `git push`                     | Push commits to remote             |
| `git pull`                     | Fetch and integrate remote changes |

## Key Takeaways

- Git helps track changes and maintain project history.
- The working tree is where files are modified.
- The staging area prepares changes for committing.
- Commits save snapshots in the local repository.
- `git status`, `git diff`, and `git log` help monitor and review changes.
- `.gitignore` prevents unwanted untracked files from being added.
- Meaningful commits make project history easier to understand.
- GitHub can be used to host and share the local repository.

**Daily Deliverable:** A local Git repository containing at least four meaningful commits, a `.gitignore` file, organised practice files, a short learning log, and supporting screenshots.

**This now covers the complete six-hour Day 8 plan**, including the daily deliverable. You can replace your existing `README.md` with this version.
