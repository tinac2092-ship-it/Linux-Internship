
# Day 1 – Linux Command Journal

Essential Linux commands practised during Day 1, organised by topic.

## 1. System Information Commands

These commands help us check the current user, working directory, date and system details.

| Command    | Purpose                                 |
| ---------- | --------------------------------------- |
| `whoami`   | Displays the current username.          |
| `pwd`      | Displays the current working directory. |
| `date`     | Displays the current date and time.     |
| `uname`    | Displays the kernel name.               |
| `uname -a` | Displays detailed system information.   |
| `hostname` | Displays the system's hostname.         |

### Practice

```
whoami
pwd
date
uname
uname -a
hostname
```

## 2. Manual Pages and Help

Linux provides two ways to understand commands: manual pages (`man`) and the `--help` option.

### Difference between `man` and `--help`

| `man`                                           | `--help`                                       |
| ----------------------------------------------- | ---------------------------------------------- |
| Opens a detailed manual page.                   | Displays a quick help summary.                 |
| Explains usage, options and additional details. | Shows command usage and available options.     |
| Useful for detailed learning.                   | Useful for quick reference.                    |
| Press `q` to exit.                              | Returns to the terminal after displaying help. |

### Commands

| Command        | Purpose                                                      |
| -------------- | ------------------------------------------------------------ |
| `man uname`    | Opens the detailed manual page for `uname`.                  |
| `uname --help` | Displays the help summary and available options for `uname`. |

### Practice

```
man uname
uname --help
```

**Remember:**

- Use `man command` to read a command's manual.
- Use `command --help` for a quick explanation of its usage and options, where supported.
- Press `q` to exit a manual page.

## 3. Directory and File Operations

These commands help us navigate directories, create folders and files, and view file contents.

| Command          | Purpose                                                      |
| ---------------- | ------------------------------------------------------------ |
| `ls`             | Lists files and directories.                                 |
| `ls -la`         | Lists all files, including hidden files, in detailed format. |
| `cd directory`   | Moves into the specified directory.                          |
| `cd ..`          | Moves to the parent directory.                               |
| `cd ~`           | Moves to the home directory.                                 |
| `mkdir folder`   | Creates a directory.                                         |
| `mkdir -p path`  | Creates a directory and any missing parent directories.      |
| `touch file.txt` | Creates an empty file if it does not exist.                  |
| `cat file.txt`   | Displays the contents of a file.                             |

### Practice

```
mkdir practice
cd practice
touch notes.txt
ls -la
cat notes.txt
cd ..
```

## 4. File Editing Using Vim

Vim is a terminal-based text editor used to create and edit files.

| Command / Key | Purpose                            |
| ------------- | ---------------------------------- |
| `vi file.txt` | Opens or creates a file using Vim. |
| `i`           | Enters Insert Mode to type text.   |
| `Esc`         | Returns to Command Mode.           |
| `:w`          | Saves the file.                    |
| `:wq`         | Saves and exits Vim.               |
| `:q!`         | Exits without saving changes.      |

### Practice

```
vi notes.txt
```

1. Press `i` to enter Insert Mode.
2. Type your content.
3. Press `Esc` to return to Command Mode.
4. Type `:wq` and press Enter to save and exit.

## 5. Learning Outcome

- Checked user, directory, date and system information.
- Explored Linux kernel information and hostname.
- Understood the difference between manual pages and help options.
- Used `man` and `--help` to learn commands.
- Practised directory navigation and file listing.
- Created directories and files.
- Edited and saved files using Vim.

This keeps the command journal focused on the commands you practised, with the explanations in the same order as your learning.

