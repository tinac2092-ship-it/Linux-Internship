# Git Internship – Day 10 & Day 11
## Beginner-Friendly Practical Guide

**Day 10:** Remote repositories, HTTPS vs SSH authentication, and cloning.

**Day 11:** Pull requests, code reviews, and collaboration.

**Golden Rule:** Never upload passwords, Personal Access Tokens (PATs), or private SSH keys to GitHub.

---

# PART 1: DAY 10 – Remote Repositories, HTTPS, SSH & Clone

## 1.1 Understanding Remote Repositories

A remote repository is a copy of your project stored on an online platform such as GitHub.

| Local Repository | Remote Repository |
|---|---|
| Stored on your computer | Stored on GitHub |
| You make changes here | You share changes here |
| Uses local Git history | Shared with collaborators |

**What is origin?**

`origin` is the default nickname Git gives to a remote repository.

```text
Local Computer  <-- Push / Pull -->  GitHub (origin)
```

## 1.2 HTTPS vs SSH

Both are methods of securely connecting your local Git repository to GitHub.

| HTTPS | SSH |
|---|---|
| Uses a repository URL starting with `https://` | Uses a URL starting with `git@` |
| Uses a Personal Access Token (PAT) for authentication | Uses SSH public and private keys |
| Easy to set up | Requires initial setup |
| Credentials may need to be entered or stored | Usually authenticates using your SSH key |

**HTTPS:** Think of a PAT as a special password used by Git to authenticate you.

**SSH:** Uses two keys:

- Public key (`id_ed25519.pub`) – Added to GitHub.
- Private key (`id_ed25519`) – Stays safely on your computer.

Never share your private key.

## 1.3 Practical A – Clone Using HTTPS

**Step 1: Check Git installation**

```bash
git --version
```

**Step 2: Copy a GitHub repository HTTPS URL.**

GitHub → Open repository → Code → HTTPS → Copy URL.

**Step 3: Clone the repository.**

```bash
git clone https://github.com/username/repository.git
```

**Step 4: Enter the repository.**

```bash
cd repository
```

**Step 5: Check the remote connection.**

```bash
git remote -v
```

Expected output:

```text
origin  https://github.com/username/repository.git (fetch)
origin  https://github.com/username/repository.git (push)
```

**Authentication:** When Git requests credentials, use your GitHub username and PAT, not your GitHub account password.

You only need to create a PAT if you intend to authenticate using HTTPS and your existing credential setup does not already handle it.

## 1.4 Practical B – Set Up SSH Authentication

**Step 1: Check existing SSH keys.**

```bash
ls -la ~/.ssh
```

Look for:

```text
id_ed25519
id_ed25519.pub
```

If both already exist, you can use them instead of generating another pair.

**Step 2: Generate an SSH key.**

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

Press Enter to accept the default location and set a passphrase when prompted.

**Step 3: Start SSH agent.**

```bash
eval "$(ssh-agent -s)"
```

**Step 4: Add your private key to the agent.**

```bash
ssh-add ~/.ssh/id_ed25519
```

**Step 5: Display your public key.**

```bash
cat ~/.ssh/id_ed25519.pub
```

Copy the entire output.

**Step 6: Add the public key to GitHub.**

1. Open GitHub Settings.
2. Select SSH and GPG keys.
3. Click New SSH key.
4. Paste your public key.
5. Click Add SSH key.

**Step 7: Test the SSH connection.**

```bash
ssh -T git@github.com
```

On the first connection, verify the displayed host fingerprint before typing `yes`.

Expected success message:

```text
Hi username! You've successfully authenticated,
but GitHub does not provide shell access.
```

This means your SSH authentication is working.

## 1.5 Practical C – Clone Using SSH

GitHub → Open repository → Code → SSH → Copy URL.

```bash
git clone git@github.com:username/repository.git
```

Enter the repository:

```bash
cd repository
```

Check the remote:

```bash
git remote -v
```

**Note:** Clone the HTTPS and SSH versions into separate folders if you want to practise both methods.

## 1.6 Useful Commands – Day 10

| Command | Purpose |
|---|---|
| `git clone <url>` | Download a remote repository |
| `git remote -v` | View remote URLs |
| `git remote add origin <url>` | Add a remote |
| `git remote set-url origin <url>` | Change the remote URL |
| `git push` | Upload commits |
| `git pull` | Download and integrate changes |
| `git branch -a` | View local and remote branches |
| `git log --oneline` | View commit history |
| `ls -la` | View all files, including hidden files |
| `ssh -T git@github.com` | Test SSH authentication |

## 1.7 Important Security Rules

- Never upload passwords or tokens.
- Never upload your private SSH key.
- Add sensitive files such as `.env` to `.gitignore`.
- If a token is exposed, revoke it immediately.
- Use an SSH passphrase.
- Do not edit the `.git` folder manually.

## 1.8 Day 10 – Mentor Questions

1. What is a remote repository?
2. What is the purpose of `origin`?
3. What is the difference between HTTPS and SSH?
4. What is a Personal Access Token?
5. What is the difference between public and private SSH keys?
6. What does `git clone` do?
7. What does `ssh -T git@github.com` check?

## 1.9 Day 10 – Evidence Checklist

- [ ] Git version output.
- [ ] HTTPS clone screenshot.
- [ ] SSH authentication success screenshot.
- [ ] SSH clone screenshot.
- [ ] `git remote -v` output.
- [ ] `git log --oneline` output.
- [ ] No credentials or private keys exposed.

---

# PART 2: DAY 11 – Pull Requests, Reviews & Collaboration

## 2.1 What is a Pull Request (PR)?

A Pull Request is a request to merge changes from one branch into another branch.

For example:

You make changes in a feature branch and request your team to review them before merging into `main`.

**Why do teams use PRs?**

- To review code before merging.
- To identify mistakes.
- To discuss improvements.
- To maintain code quality.
- To avoid directly changing the main branch.

GitHub calls it a Pull Request (PR), while GitLab calls it a Merge Request (MR).

## 2.2 Understanding the PR Workflow

```text
main branch
    |
    | Create feature branch
    v
feature branch
    |
    | Make changes
    v
Commit changes
    |
    | Push to GitHub
    v
Create Pull Request
    |
    | Code Review
    v
Feedback and Corrections
    |
    | Approval
    v
Merge into main
```

## 2.3 Practical A – Create a Feature Branch

**Step 1: Move to your main branch.**

```bash
git switch main
```

**Step 2: Get the latest changes.**

```bash
git pull origin main
```

**Step 3: Create a new feature branch.**

```bash
git switch -c feature/add-usage-section
```

Check your branch:

```bash
git branch
```

The `*` indicates your current branch.

## 2.4 Practical B – Make Changes and Commit

Add a Usage section to your README.

```bash
echo "## Usage" >> README.md
echo "Instructions for running the project." >> README.md
```

Check changes:

```bash
git status
git diff
```

Stage and commit:

```bash
git add README.md
git commit -m "Add usage section to README"
```

**Remember:**

- `git add` – Moves changes to staging.
- `git commit` – Saves staged changes in Git history.

## 2.5 Practical C – Push the Feature Branch

```bash
git push -u origin feature/add-usage-section
```

**What does `-u` mean?**

It sets the upstream connection between your local branch and the remote branch.

For future pushes, you can simply use:

```bash
git push
```

## 2.6 Practical D – Create a Pull Request on GitHub

1. Open your GitHub repository.
2. Find the Compare & pull request option.
3. Select the correct branches:
   - Base: `main`
   - Compare: `feature/add-usage-section`
4. Enter a PR title.
5. Add a description.
6. Click Create pull request.

**Sample PR description:**

```markdown
## Summary
Added a Usage section to README.md.

## Changes
- Added a Usage heading.
- Added basic project instructions.

## Testing
- Checked README formatting.
- Verified the instructions.

## Related Task
Internship Day 11 – Pull Request Practice.

## Checklist
- No credentials committed.
- Changes reviewed.
- Documentation updated.
```

## 2.7 Practical E – Understand Code Review

A code review means checking another person's changes before accepting them.

On GitHub:

1. Open the Pull Request.
2. Select Files changed.
3. Inspect the modified lines.
4. Click the comment icon to add feedback.
5. Select Review changes.

There are three main review options:

| Option | Meaning |
|---|---|
| Comment | Give feedback without approving or requesting changes |
| Approve | Changes look good |
| Request changes | Corrections are required |

**Review checklist:**

- Clarity – Is the code and documentation understandable?
- Correctness – Are the commands and changes correct?
- Scope – Does the PR contain only related changes?
- Security – Are there any exposed credentials?

**Example review comment:**

"The README mentions `run.sh`, but the actual script is named `start.sh`. Please update the filename."

## 2.8 Practical F – Respond to Review Feedback

Suppose a reviewer asks you to correct something in README.md.

Make the correction on the same feature branch.

```bash
git switch feature/add-usage-section
```

Edit the file, then:

```bash
git add README.md
git commit -m "Fix usage instructions"
git push
```

**Important:** You do not need to create another PR. Pushing new commits to the same branch automatically updates the existing PR.

Reply to the review comment and resolve the conversation once the issue is addressed.

## 2.9 Understanding Merge Conflicts

A merge conflict happens when Git cannot automatically combine changes.

For example, two people modify the same section of a file.

First, update your local main branch:

```bash
git switch main
git pull origin main
```

Return to your feature branch:

```bash
git switch feature/add-usage-section
```

Merge the latest main changes:

```bash
git merge main
```

If a conflict occurs:

1. Open the affected file.
2. Find conflict markers.
3. Decide which changes to keep.
4. Remove the conflict markers.
5. Save the file.

Then:

```bash
git add README.md
git commit -m "Resolve merge conflict"
git push
```

## 2.10 After PR Approval – Merge and Cleanup

Once the reviewer approves and the PR is merged:

```bash
git switch main
git pull origin main
```

Delete the local feature branch:

```bash
git branch -d feature/add-usage-section
```

The remote branch can also be deleted:

```bash
git push origin --delete feature/add-usage-section
```

## 2.11 Useful Commands – Day 11

| Command | Purpose |
|---|---|
| `git switch main` | Switch to main |
| `git switch -c <branch>` | Create and switch branches |
| `git branch` | List local branches |
| `git status` | Check working tree |
| `git diff` | View changes |
| `git add <file>` | Stage changes |
| `git commit -m "message"` | Save changes |
| `git push -u origin <branch>` | Push a new branch |
| `git fetch` | Download remote updates |
| `git pull` | Download and integrate changes |
| `git merge main` | Merge main into current branch |
| `git branch -d <branch>` | Delete a merged local branch |
| `git log --oneline --graph` | View commit history |

## 2.12 If You Don't Have a Peer Reviewer

You can practise reviewing a sample PR or create a review record.

Create a file:

```bash
vi review-record.md
```

Add:

```markdown
# Review Record

## Reviewed Change
Added Usage section to README.

## Review Comments
1. Check whether the instructions are correct.
2. Ensure the headings are clear.
3. Check for unrelated changes.

## Positive Feedback
The README structure is easy to understand.

## Decision
Request changes / Approve.

## Author Response
Updated the documentation based on feedback.
```

Save and commit:

```bash
git add review-record.md
git commit -m "Add Day 11 review record"
git push
```

**Note:** A simulated review record demonstrates your understanding, but it is not a real GitHub review. Clearly identify it as simulated in your submission.

## 2.13 Day 11 – Mentor Questions

1. What is a Pull Request?
2. Why do developers create feature branches?
3. What is the difference between a branch and a repository?
4. What does `git push -u` do?
5. What is code review?
6. What is the difference between Approve and Request changes?
7. How do you respond to reviewer feedback?
8. What is a merge conflict?
9. What is the difference between `git fetch` and `git pull`?
10. Why should developers avoid directly pushing to `main`?

## 2.14 Day 11 – Evidence Checklist

- [ ] Feature branch created.
- [ ] Changes committed.
- [ ] Feature branch pushed to GitHub.
- [ ] PR title and description screenshot.
- [ ] Files changed screenshot.
- [ ] Review comments or simulated review record.
- [ ] Follow-up commit screenshot.
- [ ] Git commit history screenshot.
- [ ] No credentials committed.

---

# PART 3: Common Git Errors and Solutions

| Error | Reason | Solution |
|---|---|---|
| `Permission denied (publickey)` | SSH authentication failed | Check SSH key and GitHub settings |
| `Authentication failed` | Invalid credentials | Check PAT or credential setup |
| `remote origin already exists` | Remote already configured | Use `git remote set-url origin <url>` |
| `fatal: not a git repository` | Wrong directory | Navigate to the repository |
| `non-fast-forward` | Remote has newer commits | Fetch and integrate remote changes before pushing |
| `src refspec does not match any` | Wrong branch name or no commit | Check branch and commit status |
| Merge conflict | Changes overlap | Resolve conflicts manually and commit |

---

# PART 4: Final Internship Submission

### Day 10
- [ ] HTTPS and SSH authentication practised.
- [ ] Repository cloned.
- [ ] Remote details checked.
- [ ] Learning log completed.
- [ ] Screenshots saved.

### Day 11
- [ ] Feature branch created.
- [ ] Changes committed and pushed.
- [ ] Pull Request created or review simulated.
- [ ] Review feedback practised.
- [ ] Learning log completed.
- [ ] Screenshots saved.

### Final Security Check
- [ ] No passwords or PATs in the repository.
- [ ] No private SSH keys uploaded.
- [ ] Sensitive files added to `.gitignore`.

**Final takeaway:**

- Day 10 teaches how to connect your local repository to GitHub securely.
- Day 11 teaches how developers collaborate, review changes, and merge code safely.

**Remember:** Create a branch → Make changes → Commit → Push → Create PR → Review → Fix → Merge.
