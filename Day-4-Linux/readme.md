
# Day 4 – Complete Revision Notes

Users, Groups, Permissions and Ownership

## 1. Objective
Apply Linux access-control basics safely.

## 2. Setup
```bash
mkdir -p ~/Linux-Internship/Day-4-Linux/screenshots
cd ~/Linux-Internship/Day-4-Linux
```
- `mkdir` : make directory
- `-p` : parents (create missing parent folders; no error if it exists)
- `cd` : change directory

## 3. Hour 1: Users, groups, root and sudo
- **User:** an account
- **Group:** a set of users
- **root:** the administrator
- **sudo:** run a command as another user, normally root

### whoami
- `whoami` : show the current username

### sudo
| Command | Meaning |
|---|---|
| `sudo whoami` | Run `whoami` as administrator; shows `root` |
| `sudo -u dev1 whoami` | Run as another user (u = user); shows `dev1`. Works only after `dev1` is created in Hour 5 |
| `sudo -l` | List what you are allowed to run (l = list) |
| `sudo -k` | Forget the saved password (k = kill) |
| `sudo -i` | Open a root shell (i = login). Not needed here; type `exit` to leave |

## 4. Hours 2-3: Identity and permissions

### id
- `id` : user ID, group ID and all groups
- `id -u` : user ID only (u = user)
- `id -g` : main group ID only (g = group)
- `id -G` : all group IDs (G = groups)
- `id -un` : username (n = name)
- `id -gn` : main group name
- `id -nG` : all group names

### groups
- `groups` : your groups
- `groups dev1` : groups of another user (only after `dev1` is created in Hour 5)

### who
- `who` : logged-in users (may be empty on WSL)
- `who -H` : show column headings (H = heading)
- `who -q` : names and count (q = quick)

### touch and ls
- `touch access-test.txt` : create an empty file, or update its time
- `ls -l access-test.txt` : permissions and owner (l = long)
- `ls -a` : include hidden files (a = all)
- `ls -ld folder` : details of the folder itself (d = directory)

### Reading permissions: `-rwxr--r--`

| Part | Meaning |
|---|---|
| `-` | File (`d` means folder) |
| `rwx` | Owner |
| `r--` | Group |
| `r--` | Others |

- **r** = read = 4
- **w** = write = 2
- **x** = execute = 1 (for a folder: permission to enter it)

| Number | Permission |
|---|---|
| 0 | `---` |
| 1 | `--x` |
| 2 | `-w-` |
| 3 | `-wx` |
| 4 | `r--` |
| 5 | `r-x` |
| 6 | `rw-` |
| 7 | `rwx` |

### chmod (change mode)
- `chmod 600 access-test.txt` : owner read and write only
- `chmod 644 access-test.txt` : owner read and write; others read
- `chmod 755 access-test.txt` : owner all; others read and execute
- `chmod u+x access-test.txt` : add execute for owner
- `chmod g-w access-test.txt` : remove write from group
- `chmod o=r access-test.txt` : set others to read only
- `chmod -v 644 access-test.txt` : show what happened (v = verbose)
- `chmod -R 750 folder` : folder and everything inside (R = recursive). Use with care

Letters: **u** = user (owner), **g** = group, **o** = others, **a** = all, **+** = add, **-** = remove, **=** = set exactly

## 5. Hour 4: Ownership

Every file has two labels:
- **Owner:** the user it belongs to
- **Group:** the group it belongs to

Check them with `ls -l access-test.txt` (l = long):

```
-rw-r--r-- 1 clementina clementina 0 ... access-test.txt
             (owner)    (group)
```

### chown = change owner
| Command | What it does |
|---|---|
| `sudo chown root access-test.txt` | Owner becomes `root` |
| `sudo chown $USER:$(id -gn) access-test.txt` | Gives owner and group back to you |

How to read the second command:
- `$USER` = your username
- `:` = separates owner and group
- `$(id -gn)` = your main group name (g = group, n = name)

### chgrp = change group
| Command | What it does |
|---|---|
| `sudo chgrp root access-test.txt` | Group becomes `root`; owner stays the same |

### Options (for chown and chgrp)
| Option | Full word | Meaning |
|---|---|---|
| `-v` | verbose | Show what happened |
| `-R` | recursive | Change a folder and everything inside (use with care) |

### Remember
- `chmod` = **what** can be done (read, write, execute)
- `chown` = **who** owns it
- `chgrp` = **which group** it belongs to
- `sudo` = run as administrator

## 6. Hour 5: Shared folder lab (least privilege)

### Check first (nothing should exist yet)
```bash
id dev1
id guest1
getent group devteam
ls -ld /srv/day4-shared
```
- `getent group devteam` : look up the group (getent = get entries)

If any already exist, stop and do not delete them.

**What each check means**

| Command | Meaning |
|---|---|
| `id dev1` | Does the user `dev1` exist? `no such user` means no |
| `id guest1` | Does the user `guest1` exist? |
| `getent group devteam` | Does the group exist? No output means no |
| `ls -ld /srv/day4-shared` | Does the folder exist? An error saying no such file means no |

### Create
```bash
sudo groupadd devteam
sudo useradd -M dev1
sudo useradd -M guest1
sudo usermod -aG devteam dev1
sudo mkdir /srv/day4-shared
sudo chown root:devteam /srv/day4-shared
sudo chmod 2770 /srv/day4-shared
ls -ld /srv/day4-shared
```
| Command | Meaning |
|---|---|
| `sudo groupadd devteam` | Create the group `devteam` |
| `sudo useradd -M dev1` | Create user `dev1` without a home folder (M = no home) |
| `sudo useradd -M guest1` | Create user `guest1` without a home folder |
| `sudo usermod -aG devteam dev1` | Add `dev1` to `devteam` (a = append, G = extra groups) |
| `sudo mkdir /srv/day4-shared` | Create the shared folder |
| `sudo chown root:devteam /srv/day4-shared` | Owner `root`, group `devteam` |
| `sudo chmod 2770 /srv/day4-shared` | Owner and group: all access; others: none. `2` = new files take the folder's group |
| `ls -ld /srv/day4-shared` | Check the folder's permissions (l = long, d = directory itself) |

- `useradd -m` : create a user with a home folder (not used here)
- `useradd -s /bin/bash` : choose the login shell (s = shell; not used here)

Expected: `drwxrws---` with `root devteam`

### Test
```bash
sudo -u dev1 touch /srv/day4-shared/dev.txt       # should work
sudo -u dev1 ls -l /srv/day4-shared               # should work
sudo -u guest1 ls /srv/day4-shared                # should be denied
sudo -u guest1 touch /srv/day4-shared/guest.txt   # should be denied
```

**What each test means**

| Command | Meaning |
|---|---|
| `sudo -u dev1 touch /srv/day4-shared/dev.txt` | Can a team member create a file? Should work |
| `sudo -u dev1 ls -l /srv/day4-shared` | Can a team member list the folder? Should work |
| `sudo -u guest1 ls /srv/day4-shared` | Can an outsider list it? Should be denied |
| `sudo -u guest1 touch /srv/day4-shared/guest.txt` | Can an outsider create a file? Should be denied |

## 7. Permission matrix

| User | In devteam? | Action | Intended | Tested result |
|---|---|---|---|---|
| dev1 | Yes | List | Allow | |
| dev1 | Yes | Create file | Allow | |
| guest1 | No | List | Deny | |
| guest1 | No | Create file | Deny | |

## 8. Cleanup (only items created in this lab, after screenshots)

| Command | Meaning |
|---|---|
| `sudo rm -r /srv/day4-shared` | Delete the shared folder and its contents (r = recursive) |
| `sudo userdel dev1` | Delete the user `dev1` |
| `sudo userdel guest1` | Delete the user `guest1` |
| `sudo groupdel devteam` | Delete the group `devteam` |

## 9. Other commands used
- `mv -n old new` : rename without overwriting (n = no-clobber)
- `mv -i old new` : ask before overwriting
- `nano file` : edit (Ctrl+O save, Enter, Ctrl+X exit)
- `cat file` : show a file

## 10. Submit

| Command | Meaning |
|---|---|
| `cd ~/Linux-Internship` | Go to the repository folder |
| `git add Day-4-Linux` | Select Day 4 changes |
| `git status` | Check what will be committed |
| `git commit -m "Add Day 4 users and permissions"` | Save with a message (m = message) |
| `git pull` | Get changes from GitHub |
| `git push` | Upload commits to GitHub |

## 11. Mentor questions

| Question | Answer |
|---|---|
| chmod, chown, chgrp? | Change permissions, owner, group |
| What is root? | The administrator account |
| What is least privilege? | Give only the access needed |
| Why not 777? | Everyone gets read, write and execute |
| Why use -aG together? | To add a group without removing others |

## 12. Learning log
- **I learned:**
- **I found difficult:**
- **I will practise next:**

