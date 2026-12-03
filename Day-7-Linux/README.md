Here is a beginner-friendly, clear and complete `README.md` for your **Day 7 – Bash Scripting Fundamentals**. It covers all five hours, the concepts you practised, commands, examples, and your automated backup project without unnecessary explanations.

Paste this into your `README.md` file.

# Day 7 – Bash Scripting Fundamentals

## Overview

Day 7 focused on learning Bash scripting and automating basic Linux tasks. I learned how to write, execute, and manage shell scripts using variables, user input, arguments, conditions, loops, and file operations.

## Learning Objectives

- Understand Bash scripts and their purpose.
- Create and execute `.sh` files.
- Work with variables and user input.
- Understand positional arguments and exit codes.
- Use conditional statements and loops.
- Automate file backups using a Bash script.

## 1. Introduction to Bash Scripting

**Bash (Bourne Again Shell)** is a command-line interpreter used to execute commands and automate tasks in Linux.

A Bash script is a file containing multiple Linux commands that execute in sequence.

Basic script structure:

```
#!/usr/bin/env bash

# My first Bash script
echo "Hello, Linux!"
```

Execute a script:

```
bash hello.sh
```

Give execute permission and run directly:

```
chmod +x hello.sh
./hello.sh
```

## 2. Variables and User Input

Variables store information that can be reused in a script.

```
name="Clementina"
role="Linux Intern"

echo "Name: $name"
echo "Role: $role"
```

Take input from the user:

```
read -p "Enter your name: " name
echo "Hello, $name"
```

**Important:**

- `$name` displays the variable's value.
- Double quotes allow variable expansion.
- Single quotes display text literally.
- `$(date +%F)` executes a command and inserts its output.

## 3. Positional Arguments and Exit Codes

Positional arguments allow users to pass values while executing a script.

Example:

```
./arguments.sh apple mango
```

Important special variables:

| Variable | Meaning                             |
| -------- | ----------------------------------- |
| `$0`     | Script name                         |
| `$1`     | First argument                      |
| `$2`     | Second argument                     |
| `$#`     | Total number of arguments           |
| `$@`     | All arguments                       |
| `$?`     | Exit status of the previous command |

**Exit codes:**

- `exit 0` – Successful execution.
- `exit 1` – Failure (in this example).

Check the previous command's exit status:

```
echo $?
```

## 4. Conditional Statements

Conditions allow scripts to make decisions.

**if statement:**

```
if [ 10 -gt 5 ]; then
    echo "10 is greater than 5"
fi
```

**if-else statement:**

```
if [ "$age" -ge 18 ]; then
    echo "You are an adult"
else
    echo "You are a minor"
fi
```

**if-elif-else example:**

```
if [ "$number" -gt 0 ]; then
    echo "Positive number"
elif [ "$number" -lt 0 ]; then
    echo "Negative number"
else
    echo "Zero"
fi
```

Common comparison operators:

| Operator | Meaning                  |
| -------- | ------------------------ |
| `-eq`    | Equal to                 |
| `-ne`    | Not equal to             |
| `-gt`    | Greater than             |
| `-lt`    | Less than                |
| `-ge`    | Greater than or equal to |
| `-le`    | Less than or equal to    |

File conditions:

- `-f` – Checks whether a regular file exists.
- `-d` – Checks whether a directory exists.
- `-e` – Checks whether a file or directory exists.

## 5. Loops and Script Permissions

Loops execute a set of commands repeatedly.

**For loop:**

```
for item in apple mango orange
do
    echo "$item"
done
```

**While loop:**

```
count=1

while [ "$count" -le 5 ]
do
    echo "Count: $count"
    count=$((count + 1))
done
```

**Script permissions:**

```
ls -l conditions-loops.sh
chmod +x conditions-loops.sh
./conditions-loops.sh
```

`chmod +x` adds execute permission, allowing the script to run directly.

## 6. Mini Project – Automated Dated Backup

**Objective:** Create a Bash script that automatically copies files from a source directory into a dated backup directory.

### Step 1: Create sample files

```
mkdir -p sample-data

echo "Linux learning notes" > sample-data/notes.txt
echo "Bash scripting practice" > sample-data/practice.txt
```

### Step 2: Create the backup script

Create `backup.sh` and add:

```
#!/usr/bin/env bash

# Source directory
SOURCE="sample-data"

# Create a date-based backup folder
DATE=$(date +%F)
BACKUP="backups/backup-$DATE"

# Check whether the source directory exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory not found"
    exit 1
fi

# Create the backup directory
mkdir -p "$BACKUP"

# Copy source files into the backup directory
cp -r "$SOURCE/." "$BACKUP/"

# Display success message
echo "Backup completed successfully"
echo "Backup location: $BACKUP"

# Exit successfully
exit 0
```

### Step 3: Execute the script

```
chmod +x backup.sh
./backup.sh
```

### Step 4: Verify the backup

```
tree backups

cat sample-data/notes.txt
cat backups/backup-2026-12-03/notes.txt
```

The original and backed-up files should contain the same content.

### Step 5: Test error handling

Temporarily rename the source directory:

```
mv sample-data sample-data-old
./backup.sh
echo $?
```

Expected result:

```
Error: Source directory not found
1
```

Restore the directory:

```
mv sample-data-old sample-data
```

**Project Outcome:**

- Created sample files.
- Automated the backup process.
- Generated a date-based backup folder.
- Verified copied files.
- Tested error handling and exit codes.

## Important Commands – Quick Revision

| Command            | Purpose                              |
| ------------------ | ------------------------------------ |
| `nano file.sh`     | Create or edit a script              |
| `cat file.sh`      | Display script contents              |
| `bash file.sh`     | Execute using Bash                   |
| `chmod +x file.sh` | Add execute permission               |
| `./file.sh`        | Run script directly                  |
| `read -p`          | Accept user input                    |
| `echo`             | Display output                       |
| `mkdir -p`         | Create directories                   |
| `cp -r`            | Copy directories and contents        |
| `date +%F`         | Display date in YYYY-MM-DD format    |
| `ls -l`            | View file permissions                |
| `tree`             | Display directory structure          |
| `echo $?`          | Check previous command's exit status |

## Key Takeaways

By completing Day 7, I learned how to:

1. Write and execute Bash scripts.
2. Use variables and accept user input.
3. Pass arguments to scripts.
4. Understand exit codes and error handling.
5. Apply conditions and loops.
6. Manage script permissions.
7. Automate file backups using Bash.

**Final Outcome:** Successfully completed Bash scripting fundamentals and implemented an automated dated backup project with basic error handling.

**Save it using:**

```
cd ~/Linux-Internship/Day-7-Linux
nano README.md
```

Paste the content, save with `Ctrl + O`, press `Enter`, and exit with `Ctrl + X`.

Your README follows your actual Day 7 practice and project.&#x20;

Pasted text(7).txt

