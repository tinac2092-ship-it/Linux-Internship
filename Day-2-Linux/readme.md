# Day 2 – Complete Revision Notes

Files, Directories and Paths

## 1. Day 2 objective

Learn how to:

- Move between folders using paths.
- Create, copy, move, rename and remove files.
- Use hidden files, wildcards and Tab completion.
- Organize a project folder.

## 2. Hour 1: Paths and navigation
| Command | Purpose |
|---|---|
| `pwd` | Show the current folder |
| `ls`, `ls -l` | List contents, with details |
| `cd folder` | Enter a folder |
| `cd ..` | Go up one level |
| `mkdir -p` | Create folders, including parent folders |
| `tree` | Show the folder structure |

- **Absolute path:** starts from `/`, for example `/home/clementina/Linux-Internship`
- **Relative path:** starts from the current folder, for example `practice`


## 3. Hours 2-3: Managing files and folders

## 3. Hours 2-3: Managing files and folders

### touch (make an empty file)
- `touch a.txt` : create a file, or update its time
- `touch -c a.txt` : do not create a new file (c = no-create)

### cp (copy: the original stays)
- `cp a.txt b.txt` : copy a file
- `cp a.txt docs/` : copy into a folder
- `cp -r docs backup` : copy a folder and its contents (r = recursive)
- `cp -i a.txt b.txt` : ask before replacing (i = interactive)
- `cp -n a.txt b.txt` : never overwrite (n = no-clobber)
- `cp -v a.txt b.txt` : show what was copied (v = verbose)

### mv (move or rename)
- `mv old.txt new.txt` : rename
- `mv a.txt docs/` : move into the docs folder
- `mv -i a.txt docs/` : ask before replacing (i = interactive)
- `mv -n a.txt docs/` : never overwrite (n = no-clobber)
- `mv -v a.txt docs/` : show what was moved (v = verbose)

### rm (remove: no recycle bin)
- `rm a.txt` : delete a file
- `rm -i a.txt` : ask before deleting (i = interactive)
- `rm -r docs` : delete a folder and everything inside (r = recursive)
- `rm -f a.txt` : delete without asking (f = force)

### rmdir (remove an empty folder)
- `rmdir docs` : delete an empty folder
- `rmdir -p a/b` : delete b, then a, if empty (p = parents)

### file (type of file)
- `file a.txt` : shows the type, for example `empty`

### stat (details of a file)
- `stat a.txt` : shows size, permissions, owner and times

### Memory trick
**i** = ask me, **n** = never overwrite, **v** = show me, **r** = everything inside, **f** = force

## 4. Hour 4: Hidden files, wildcards and Tab completion

### A. Hidden files
A hidden file has a name that starts with a dot, such as `.secret`.

```bash
touch .secret notes.txt
ls        # .secret is not shown
ls -a     # .secret is shown
```

In `ls -a` output, `.` is the current folder and `..` is the folder one level up.

### B. Wildcards
Wildcards are symbols used to match file names.

```bash
touch file1.log file2.log file10.log
ls *.log
ls file?.log
ls file[12].log
```

| Command | Output | Why |
|---|---|---|
| `ls *.log` | `file1.log file10.log file2.log` | `*` = any number of characters |
| `ls file?.log` | `file1.log file2.log` | `?` = exactly one character, so `10` does not match |
| `ls file[12].log` | `file1.log file2.log` | `[12]` = 1 or 2 |

### C. Tab completion
Tab completion finishes a name for you.

1. `touch notes.txt` (only needed if the file doesn't already exist)
2. Type `cat no`
3. Press **Tab** (it becomes `cat notes.txt`)
4. Press **Enter**

## 5. Hour 5: Lab
I created a sample project and organized its files by type.

```
sample-project/
├── docs/
│   └── intro.txt
├── images/
│   └── photo.png
└── logs/
    └── app.log
```

## 6. Hour 6: Deliverables
| Item | Contents |
|---|---|
| `folder-tree.txt` | Folder tree of the sample project |
| `command-journal.md` | Short command log |
| `screenshots/` | Evidence of practice |

## 7. Learning log
- **I learned:** how to move between folders and create, copy, move and remove files from the terminal.
- **I found difficult:** Tab completion, and saving a file in nano.
- **I will practise next:** relative paths and wildcards.
