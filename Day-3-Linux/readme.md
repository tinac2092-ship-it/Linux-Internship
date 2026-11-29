# **Day 3 – Complete Revision Notes**

Reading, Editing, Searching and Log Analysis

## **1. Day 3 objective**

Learn how to:

- Read and display text files.
- Edit files using a terminal editor.
- Search text and locate files.
- Combine commands using pipes.
- Redirect output and error messages.
- Analyze application logs and report findings.

## **2. Setup – Create a practice log**

```
mkdir -p ~/Linux-Internship/Day-3-Linux/screenshots
cd ~/Linux-Internship/Day-3-Linux
```

Create `app.log`:

```
cat > app.log << 'EOF'
INFO Server started
INFO User login
ERROR Database connection failed
WARNING Disk space low
INFO File uploaded
ERROR Database connection failed
ERROR Payment timeout
INFO User logout
EOF
```

This creates a sample log file containing 8 entries.

## **3. Hour 1 – Reading text files**

| Command                    | Purpose                                    |
| -------------------------- | ------------------------------------------ |
| `cat app.log`              | Display entire file                        |
| `nl app.log`               | Display with line numbers                  |
| `head -n 3 app.log`        | First 3 lines                              |
| `tail -n 3 app.log`        | Last 3 lines                               |
| `wc -l app.log`            | Count lines                                |
| `sort app.log`             | Arrange alphabetically                     |
| `uniq app.log`             | Remove consecutive duplicates              |
| `sort app.log \| uniq -c` | Count repeated lines                       |
| `less app.log`             | Read and scroll through file (`q` to quit) |

**Remember:** `head` shows the beginning; `tail` shows the end.

## **4. Hours 2–3 – Editing and searching**

**A. Copy a file**

```
cp app.log notes.txt
```

Creates a copy of `app.log` named `notes.txt`.

**B. Edit using Nano**

```
nano notes.txt
```

| Shortcut | Purpose |
| -------- | ------- |
| Ctrl + O | Save    |
| Enter    | Confirm |
| Ctrl + X | Exit    |
| Ctrl + W | Search  |

**C. Search using grep**

`grep` searches inside file contents.

```
grep "ERROR" app.log
grep -n "ERROR" app.log
grep -i "error" app.log
grep -c "ERROR" app.log
grep -v "INFO" app.log
```

| Option | Purpose                    |
| ------ | -------------------------- |
| `-n`   | Show line numbers          |
| `-i`   | Ignore uppercase/lowercase |
| `-c`   | Count matching lines       |
| `-v`   | Show non-matching lines    |

**D. Locate files using find**

`find` searches for files and directories.

```
find . -name "*.log"
find . -type f
find . -type f -name "*.txt"
```

**Remember:** `grep` searches inside files; `find` locates files.

## **5. Hour 4 – Pipes and redirection**

| Symbol | Purpose                                  |
| ------ | ---------------------------------------- |
| `\|`  | Pass output to another command           |
| `>`    | Write output; overwrite existing content |
| `>>`   | Append output to existing content        |
| `2>`   | Redirect error messages                  |

Examples:

```
grep "ERROR" app.log | wc -l
grep "ERROR" app.log > errors.txt
grep "WARNING" app.log >> errors.txt
ls missing.txt 2> problem.txt
```

**Understand the difference:**

- `|` connects commands.
- `>` replaces file contents.
- `>>` adds content at the end.
- `2>` saves error output.

## **6. Hour 5 – Application log analysis**

**Objective:** Count log types and identify repeated errors.

```
grep -c "INFO" app.log
grep -c "WARNING" app.log
grep -c "ERROR" app.log
```

**Expected results**

| Log type  | Count |
| --------- | ----- |
| INFO      | 4     |
| WARNING   | 1     |
| ERROR     | 3     |
| **Total** | **8** |

Find repeated errors:

```
grep "ERROR" app.log | sort | uniq -c | sort -nr
```

Expected findings:

- Database connection failed – 2 times.
- Payment timeout – 1 time.

**How it works:**

1. `grep` extracts errors.
2. `sort` groups identical lines.
3. `uniq -c` counts repetitions.
4. `sort -nr` sorts counts from highest to lowest.

## **7. Hour 6 – Documentation and submission**

Create three documentation files:

```
nano report.md
nano command-journal.md
nano README.md
```

| File                 | Purpose                             |
| -------------------- | ----------------------------------- |
| `README.md`          | Day 3 overview and topics           |
| `command-journal.md` | Commands practised and explanations |
| `report.md`          | Log analysis results and findings   |

Capture screenshots of:

1. Hour 1 reading commands.
2. Hours 2–3 editing and searching.
3. Hour 4 pipes and redirection.
4. Hour 5 log analysis.
5. Hour 6 documentation.

Save them inside `screenshots/`.

**GitHub submission:**

```
cd ~/Linux-Internship
git status
git add Day-3-Linux
git commit -m "Add Day 3 text and log analysis practice"
git push
```

## **8. Important revision questions**

| Question                         | Answer                                                    |
| -------------------------------- | --------------------------------------------------------- |
| What is a log file?              | A record of application or system activities.             |
| What is `cat`?                   | Displays file contents.                                   |
| What is `less`?                  | Reads files page by page.                                 |
| What is `grep`?                  | Searches text inside files.                               |
| What is `find`?                  | Locates files and directories.                            |
| What is `nano`?                  | A terminal text editor.                                   |
| What is a pipe?                  | Connects one command's output to another command's input. |
| Difference between `>` and `>>`? | Overwrite versus append.                                  |
| What is `2>`?                    | Redirects error messages.                                 |
| Why use `sort` with `uniq`?      | To group identical lines before counting them.            |

## **9. Final completion checklist**

- Hour 1 – Reading commands
- Hours 2–3 – Editing and searching
- Hour 4 – Pipes and redirection
- Hour 5 – Log analysis
- Hour 6 – Documentation and screenshots
- GitHub commit and push

**Key takeaway:** Day 3 teaches you how to read, edit, search and analyze Linux text files. These skills are particularly useful when investigating application logs and identifying errors in DevOps monitoring.
