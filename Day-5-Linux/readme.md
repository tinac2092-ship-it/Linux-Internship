worker.sh – Sample process script.

worker.log – Records worker activity.

ps_snapshot.txt – Captured process details using ps.

top_snapshot.txt – Captured process monitoring details using top.Here is your complete Day 5 `README.md`, covering all six hours, command explanations, practical exercises, examples, important differences, DevOps applications and mentor interview questions.
Here is your complete Day 5 `README.md`, covering all six hours, command explanations, practical exercises, examples, important differences, DevOps applications and mentor interview questions.

I've kept the explanations beginner-friendly and organized, following the same learning style as your previous days.

# Day 5 – Linux Process Management and System Health Monitoring

## Overview

Day 5 focuses on understanding Linux processes, managing background and foreground jobs, working with signals, monitoring system resources, inspecting services and performing a practical process lifecycle exercise.

**Learning objectives:**

- Understand processes, PIDs and PPIDs.
- Monitor processes using `ps`, `top` and `htop`.
- Manage foreground and background jobs.
- Understand Linux signals and the `kill` command.
- Monitor disk space, RAM, CPU load and system uptime.
- Understand services and `systemctl`.
- Create, monitor, suspend, resume and terminate a sample worker process.
- Capture command outputs and maintain practical evidence.

---

## Setup

Navigate to the Day 5 directory:

```
cd ~/Linux-Internship/Day-5-Linux
pwd
```

---

# Hour 1 – Process Management

## 1. What is a Process?

A process is a program that is currently running on a Linux system.

Examples:

- Running a browser.
- Executing a Linux command.
- Running a database.
- Starting an application or server.

Every process has the following information:

| Term         | Meaning                                      |
| ------------ | -------------------------------------------- |
| PID          | Process ID – unique identification number    |
| PPID         | Parent Process ID – ID of the parent process |
| Owner        | User who owns the process                    |
| State        | Current condition of the process             |
| CPU usage    | Processor resources used                     |
| Memory usage | RAM consumed by the process                  |

PID 1 is the first userspace process and is commonly managed by `systemd` on modern Linux distributions.

## 2. ps – Process Status

The `ps` command displays information about running processes.

### Commands

```
ps
```

Displays processes associated with the current terminal.

```
ps -ef
```

Displays all processes in full format.

```
ps aux
```

Displays processes with CPU and memory usage.

```
ps -ef | head -20
```

Displays the first 20 lines.

```
ps -u $USER
```

Displays processes belonging to the current user.

```
ps -ef | grep bash
```

Searches for Bash processes.

```
echo $$
```

Displays the PID of the current shell.

### Important options

| Option | Meaning                               |
| ------ | ------------------------------------- |
| -e     | Every process                         |
| -f     | Full-format listing                   |
| a      | Processes associated with terminals   |
| u      | User-oriented format                  |
| x      | Includes processes without a terminal |

### Important columns

| Column | Meaning                |
| ------ | ---------------------- |
| PID    | Process ID             |
| PPID   | Parent Process ID      |
| USER   | Process owner          |
| STAT   | Process state          |
| %CPU   | CPU usage              |
| %MEM   | Memory usage           |
| CMD    | Command being executed |

### Common process states

- R – Running or runnable.
- S – Sleeping.
- T – Stopped.
- Z – Zombie.

## 3. top – Live Process Monitoring

The `top` command displays running processes and updates their resource usage continuously.

```
top
```

Useful keys inside `top`:

| Key | Purpose                      |
| --- | ---------------------------- |
| q   | Quit                         |
| M   | Sort by memory usage         |
| P   | Sort by CPU usage            |
| 1   | Display individual CPU cores |
| k   | Send a signal to a process   |

Important information displayed:

- Tasks – Number of processes.
- CPU – Processor usage.
- Memory – RAM usage.
- Load average – Workload over 1, 5 and 15 minutes.

## 4. htop – Interactive Process Monitoring

```
htop
```

`htop` is a more user-friendly process monitoring tool.

Features:

- Colourful process display.
- Scrolling and searching.
- Interactive process management.
- CPU and memory monitoring.

If not installed:

```
which htop || sudo apt install -y htop
```

## 5. Difference between ps, top and htop

| Command | Purpose                                       |
| ------- | --------------------------------------------- |
| ps      | Takes a snapshot of processes                 |
| top     | Displays live process information             |
| htop    | Interactive and user-friendly live monitoring |

## 6. Save Process Evidence

```
ps aux | head -15 > ps_snapshot.txt
top -b -n 1 | head -20 > top_snapshot.txt
```

- `>` redirects output into a file.
- `-b` runs top in batch mode.
- `-n 1` takes one snapshot.

---

# Hour 2 – Job Control and Linux Signals

## Part A – Foreground and Background Jobs

### 1. What is a Job?

A job is a command or group of commands managed by the current shell.

A job can contain one or more processes.

### 2. Foreground Process

A foreground process runs directly in the terminal and occupies it until it finishes or is suspended.

Example:

```
sleep 300
```

The terminal waits while the command executes.

### 3. Background Process

A background process runs without blocking the terminal.

Example:

```
sleep 300 &
```

The `&` symbol starts the command in the background.

Now we can execute other commands in the same terminal.

### 4. Job Control Commands

```
sleep 300 &
sleep 400 &
```

Starts two background jobs.

```
jobs
```

Lists jobs managed by the current shell.

```
jobs -l
```

Displays jobs along with their PIDs.

```
fg %1
```

Brings Job 1 to the foreground.

```
bg %1
```

Resumes Job 1 in the background if it is suspended.

### Keyboard shortcuts

| Shortcut | Purpose                         |
| -------- | ------------------------------- |
| Ctrl + C | Interrupts a foreground process |
| Ctrl + Z | Suspends a foreground process   |

### Example workflow

```
sleep 300 &
jobs
fg %1
```

Press `Ctrl + Z` to suspend the foreground job.

Then:

```
jobs
bg %1
jobs
```

The job resumes in the background.

### Difference between Foreground and Background

| Foreground                | Background                  |
| ------------------------- | --------------------------- |
| Occupies the terminal     | Does not block the terminal |
| User waits for completion | User can run other commands |
| Started normally          | Usually started using `&`   |

---

## Part B – Linux Signals and kill

### 1. What is a Signal?

A signal is a message sent to a process to request a particular action.

Examples:

- Terminate a process.
- Interrupt a process.
- Pause a process.
- Resume a process.

We use the `kill` command to send signals.

### 2. List Available Signals

```
kill -l
```

Displays available Linux signals.

### 3. Important Signals

| Signal  | Number | Full form / Meaning |
| ------- | ------ | ------------------- |
| SIGTERM | 15     | Signal Terminate    |
| SIGINT  | 2      | Signal Interrupt    |
| SIGSTOP | 19     | Signal Stop         |
| SIGCONT | 18     | Signal Continue     |
| SIGKILL | 9      | Signal Kill         |

### 4. Understand Each Signal

**SIGTERM – Signal Terminate**

Politely requests a process to terminate.

```
kill PID
```

By default, `kill` sends SIGTERM.

The process gets an opportunity to perform normal cleanup.

**SIGINT – Signal Interrupt**

Interrupts a process. Commonly generated by pressing Ctrl + C.

**SIGSTOP – Signal Stop**

Pauses a process immediately.

```
kill -SIGSTOP PID
```

The process cannot catch or ignore this signal.

**SIGCONT – Signal Continue**

Resumes a stopped process.

```
kill -SIGCONT PID
```

**SIGKILL – Signal Kill**

Forcefully terminates a process.

```
kill -9 PID
```

It cannot be caught or ignored, so normal cleanup cannot happen.

### 5. Important kill Commands

```
kill -l
jobs -l
kill %2
kill -SIGSTOP PID
kill -SIGCONT PID
kill -9 PID
jobs
```

Explanation:

- `kill -l` – Lists available signals.
- `jobs -l` – Shows jobs and their PIDs.
- `kill %2` – Sends SIGTERM to Job 2.
- `kill -SIGSTOP PID` – Pauses a process.
- `kill -SIGCONT PID` – Resumes a process.
- `kill -9 PID` – Forcefully terminates a process.
- `jobs` – Checks the remaining shell jobs.

**Important:** Always try SIGTERM before SIGKILL. Only practise on your own test processes. Never terminate unfamiliar system processes or PID 1.

---

# Hour 3 – System Health Monitoring

System health monitoring means checking whether a computer or server has enough resources to operate properly.

We monitor:

1. Disk space.
2. Memory (RAM).
3. CPU load.
4. System uptime.

## 1. df -h – Disk Space

The `df` command means Disk Free.

```
df -h
```

- `df` – Displays filesystem disk space.
- `-h` – Human-readable units such as MB and GB.

### Important columns

| Column     | Meaning                    |
| ---------- | -------------------------- |
| Filesystem | Storage filesystem         |
| Size       | Total storage              |
| Used       | Occupied storage           |
| Avail      | Available storage          |
| Use%       | Percentage of storage used |
| Mounted on | Filesystem location        |

**Purpose:** Helps identify filesystems running low on disk space.

## 2. du – Disk Usage

The `du` command means Disk Usage.

```
du -sh ~/Linux-Internship
```

Explanation:

- `du` – Disk usage.
- `-s` – Summary only.
- `-h` – Human-readable.
- `~/Linux-Internship` – Folder being checked.

Displays the total size of the specified folder.

### Check individual folder sizes

```
du -h --max-depth=1 ~/Linux-Internship | sort -h
```

- `--max-depth=1` – Displays the main folder and its immediate subfolders.
- `sort -h` – Sorts sizes from smallest to largest.

### Difference between df and du

| df                                  | du                               |
| ----------------------------------- | -------------------------------- |
| Checks filesystem storage           | Checks folder or file storage    |
| Displays used and available space   | Displays occupied folder space   |
| Useful for monitoring disk capacity | Useful for finding large folders |

## 3. free -h – Memory Monitoring

RAM stands for Random Access Memory.

It is temporary memory used by applications and programs while running.

```
free -h
```

Displays RAM and swap memory usage.

### Important columns

| Column     | Meaning                                         |
| ---------- | ----------------------------------------------- |
| Total      | Total memory                                    |
| Used       | Memory currently used                           |
| Free       | Completely unused memory                        |
| Shared     | Shared memory                                   |
| Buff/cache | Memory used for buffers and cache               |
| Available  | Estimated memory available for new applications |

**Important:** Focus on Available memory, not just Free memory.

Linux uses spare memory for caching and can release much of it when applications need it.

### What is Swap?

Swap is disk space used as additional virtual memory when RAM is under pressure.

Swap is slower than physical RAM.

**Purpose:** Helps identify memory pressure that could affect applications and containers.

## 4. uptime – System Uptime

```
uptime
```

Displays:

- Current system time.
- How long the system has been running.
- Number of logged-in users.
- Load average.

Example:

```
23:10:15 up 5 days, 3:20, 2 users, load average: 0.25, 0.40, 0.35
```

The load average represents:

- First number – Last 1 minute.
- Second number – Last 5 minutes.
- Third number – Last 15 minutes.

### What is Load Average?

Load average indicates the workload on the system, including processes running or waiting for CPU and certain I/O resources.

Compare it with the number of available CPU cores to understand whether the workload is high.

## 5. nproc – CPU Cores

```
nproc
```

Displays the number of available processing units.

Example:

```
4
```

Means four processing units are available.

A load average of 2 on a four-core system is generally manageable, but actual performance also depends on workload and resource waiting.

## 6. Save System Health Evidence

```
{
date
echo "----- DISK SPACE -----"
df -h
echo "----- MEMORY -----"
free -h
echo "----- UPTIME -----"
uptime
echo "----- CPU CORES -----"
nproc
} > health_snapshot.txt
```

This saves disk, memory, uptime and CPU information into one file.

---

# Hour 4 – Linux Services and systemctl

## 1. What is a Service?

A service is a program that runs in the background and provides a particular function.

Examples:

| Service    | Purpose              |
| ---------- | -------------------- |
| SSH        | Remote access        |
| Cron       | Scheduled tasks      |
| PostgreSQL | Database service     |
| Docker     | Container management |

## 2. What is systemd?

`systemd` is a system and service manager.

It manages:

- Starting services.
- Stopping services.
- Restarting services.
- Starting services automatically during boot.

`systemctl` is the command used to communicate with systemd.

Remember:

- systemd = Manager.
- systemctl = Management command.
- Service = Program being managed.

## 3. Check systemd Support

```
ps -p 1 -o comm=
```

Displays the command name of PID 1.

If it shows `systemd`, systemd is running as PID 1.

```
systemctl --version
```

Displays the installed systemctl version.

**WSL note:** systemd support depends on the WSL configuration. If systemd is not running, systemctl service commands may not work. Document the limitation instead of changing system services unnecessarily.

## 4. Inspect Services

```
systemctl status ssh
```

Checks SSH service status.

```
systemctl list-units --type=service --state=running | head -15
```

Lists running services and displays the first 15 lines.

```
systemctl is-active cron
```

Checks whether cron is running now.

```
systemctl is-enabled cron
```

Checks whether cron is configured to start automatically during boot.

```
systemctl list-unit-files --type=service | head -15
```

Displays the first 15 available service unit files.

## 5. Important systemctl Commands

| Command    | Purpose                               |
| ---------- | ------------------------------------- |
| status     | Checks service status and recent logs |
| start      | Starts a service now                  |
| stop       | Stops a service now                   |
| restart    | Stops and starts a service            |
| enable     | Configures automatic startup          |
| disable    | Disables automatic startup            |
| is-active  | Checks whether service is running     |
| is-enabled | Checks boot configuration             |

### Difference between start and enable

- `start` – Starts the service immediately.
- `enable` – Configures the service to start automatically during boot.

A service can be running without being enabled.

**Safety:** Only change the state of a harmless service when you understand its purpose. Do not stop unfamiliar system services.

## 6. Save Service Evidence

If systemd is supported and cron is available:

```
systemctl status cron > service_status.txt 2>&1
```

If systemd is unsupported, document that in your learning notes rather than treating the failed command as successful evidence.

---

# Hour 5 – Practical Worker Process Lifecycle Lab

## Objective

Create a sample worker process and follow its lifecycle:

1. Create.
2. Start.
3. Monitor.
4. Suspend.
5. Resume.
6. Terminate.

## Step 1 – Create the Worker Script

```
cat > worker.sh << 'EOF'
#!/bin/bash
echo "Worker started with PID $$"
i=0
while true; do
  i=$((i+1))
  echo "tick $i $(date +%T)" >> worker.log
  sleep 2
done
EOF
```

### Explanation

| Code            | Meaning                    |
| --------------- | -------------------------- |
| `#!/bin/bash`   | Runs the script using Bash |
| `echo`          | Displays a message         |
| `$$`            | Current shell's PID        |
| `i=0`           | Initializes the counter    |
| `while true`    | Repeats continuously       |
| `i=$((i+1))`    | Increases counter by one   |
| `date +%T`      | Displays current time      |
| `>> worker.log` | Appends output to the log  |
| `sleep 2`       | Waits for two seconds      |

## Step 2 – Make the Script Executable

```
chmod +x worker.sh
```

- `chmod` – Changes file permissions.
- `+x` – Adds execute permission.

## Step 3 – Start the Worker Process

```
./worker.sh &
```

Starts the worker in the background.

```
echo $!
```

Displays the PID of the most recently started background process.

```
jobs -l
```

Displays background jobs and their PIDs.

Example from practice:

```
[2]+ 3817 Running ./worker.sh &
```

The actual PID may differ each time.

## Step 4 – Monitor the Worker

Use the actual PID instead of the word PID.

```
ps -o pid,ppid,stat,%cpu,%mem,etime,cmd -p 3817
```

Explanation:

| Column  | Meaning                    |
| ------- | -------------------------- |
| PID     | Process ID                 |
| PPID    | Parent Process ID          |
| STAT    | Process state              |
| %CPU    | CPU usage                  |
| %MEM    | Memory usage               |
| ELAPSED | Time since process started |
| CMD     | Running command            |

Example:

```
PID   PPID STAT %CPU %MEM ELAPSED CMD
3817  309   S    0.1  0.0  03:26   /bin/bash ./worker.sh
```

`S` means sleeping. This is normal because the script waits for two seconds during each loop.

Check the process:

```
ps -p 3817
```

## Step 5 – Check Worker Logs

```
tail -n 5 worker.log
```

Displays the last five lines of the worker log.

- `tail` – Displays the end of a file.
- `-n 5` – Displays the last five lines.
- `worker.log` – Log file containing worker activity.

## Step 6 – Monitor Using top

```
top -p 3817
```

Displays live resource information for the selected process.

Press `q` to quit.

## Step 7 – Check Process Information

```
cat /proc/3817/status | head -10
```

Displays the first ten lines of the process status information.

`/proc` is a virtual filesystem that provides information about processes and the Linux kernel.

```
ls -l /proc/3817/cwd
```

Displays the working directory of the process.

## Step 8 – Suspend the Worker

```
kill -SIGSTOP 3817
```

Pauses the worker process.

Check:

```
ps -o pid,stat,cmd -p 3817
```

The STAT column should show `T` for stopped.

Check the log:

```
tail -n 2 worker.log
```

The log should stop receiving new entries while the worker is paused.

## Step 9 – Resume the Worker

```
kill -SIGCONT 3817
```

Resumes the paused process.

Check:

```
ps -o pid,stat,cmd -p 3817
```

The process should return to a running or sleeping state.

The log should start growing again.

## Step 10 – Terminate the Worker

```
kill 3817
```

Sends SIGTERM and requests graceful termination.

Check:

```
ps -p 3817
```

If only the column headings appear, the process is no longer running.

Check:

```
jobs
```

Displays remaining jobs in the current shell.

Check the final log entries:

```
tail -n 3 worker.log
```

## Step 11 – Check for Remaining Worker Processes

```
ps aux | grep worker | grep -v grep
```

Searches for processes containing the word worker while excluding the search command itself.

If no worker processes remain, there should be no matching output.

**Note:** If multiple workers were started during practice, check and terminate each of your own remaining test processes separately.

## Process Lifecycle Summary

| Stage      | Command             | Expected result               |
| ---------- | ------------------- | ----------------------------- |
| Created    | `cat > worker.sh`   | Script created                |
| Started    | `./worker.sh &`     | Background process starts     |
| Monitored  | `ps`, `top`         | Process information displayed |
| Stopped    | `kill -SIGSTOP PID` | STAT shows T                  |
| Resumed    | `kill -SIGCONT PID` | Process continues             |
| Terminated | `kill PID`          | Process exits                 |

## Step 12 – Save Lifecycle Evidence

After the worker has terminated:

```
{
echo "PID: 3817"
cat worker.log
} > lifecycle_evidence.txt
```

Replace `3817` with the actual PID used in your final practice.

---

# Hour 6 – Review and Documentation

## 1. Deliverable: System Health Snapshot

File: `health_snapshot.txt`

Contains:

- Date and time.
- Disk usage.
- Memory usage.
- System uptime.
- Available CPU cores.

Add a short interpretation:

- Which filesystem has the highest usage percentage?
- How much memory is available?
- How does the load average compare with CPU cores?

## 2. Deliverable: Process Management Notes

File: `process_notes.md`

Include:

- Process lifecycle table.
- Important signals and their purposes.
- Foreground and background jobs.
- Difference between process and job.
- systemctl explanation or WSL support limitation.

## 3. Deliverable: Learning Log

File: `learning_log.md`

Summarize:

1. What a process is and the difference between ps and top.
2. Why SIGTERM is preferred before SIGKILL.
3. Difference between df and du.
4. What you learned about services.
5. One mistake or surprise during practice.

## 4. Final Folder Check

```
ls -l ~/Linux-Internship/Day-5-Linux
```

Expected files:

```
Day-5-Linux/
├── README.md
├── ps_snapshot.txt
├── top_snapshot.txt
├── health_snapshot.txt
├── service_status.txt
├── worker.sh
├── worker.log
├── lifecycle_evidence.txt
├── process_notes.md
├── learning_log.md
└── screenshots/
```

Some files, especially `service_status.txt`, depend on whether systemd is supported in the environment.

---

# Important Mentor Interview Questions and Answers

### 1. What is a process?

A process is a program currently running on a Linux system. Every process has a unique PID.

### 2. What is the difference between a process and a job?

A process is a running program identified by a PID. A job is a command managed by the current shell.

### 3. What is the difference between ps and top?

`ps` displays a snapshot of processes, whereas `top` continuously monitors processes and resource usage.

### 4. What is the difference between foreground and background?

A foreground process occupies the terminal, whereas a background process runs without blocking the terminal.

### 5. What is the difference between Ctrl+C and Ctrl+Z?

Ctrl+C interrupts a foreground process, whereas Ctrl+Z suspends it.

### 6. Why do we use SIGTERM before SIGKILL?

SIGTERM allows a process to shut down gracefully. SIGKILL forcefully terminates it without normal cleanup.

### 7. What is load average?

Load average indicates the system workload over the last 1, 5 and 15 minutes.

### 8. Why do we use df and du?

`df` checks filesystem storage, whereas `du` checks the storage occupied by specific files and directories.

### 9. What is swap memory?

Swap is disk space used as additional virtual memory when RAM is under pressure.

### 10. What is systemctl?

`systemctl` is a command used to manage services controlled by systemd.

### 11. What is the difference between start and enable?

Start runs a service immediately, whereas enable configures it to start automatically during boot.

### 12. What is the purpose of the worker process lab?

It helps us understand the complete process lifecycle by starting, monitoring, suspending, resuming and terminating a process.

---

# Day 5 – Key Takeaways

| Topic               | Important command |
| ------------------- | ----------------- |
| Process information | `ps`              |
| Live monitoring     | `top`, `htop`     |
| Background jobs     | `jobs`            |
| Foreground          | `fg`              |
| Background          | `bg`              |
| Process signals     | `kill`            |
| Disk space          | `df -h`           |
| Folder size         | `du -sh`          |
| Memory              | `free -h`         |
| System uptime       | `uptime`          |
| CPU cores           | `nproc`           |
| Service management  | `systemctl`       |
| Process information | `/proc`           |

## Final Learning Outcome

After completing Day 5, I understand the basics of Linux process management, job control, signals, system resource monitoring and service management.

I also practised creating a sample worker process, monitoring its resource usage, suspending it, resuming it and terminating it.

These concepts are useful in DevOps because they help monitor system health, investigate resource usage and understand how applications and background processes behave in a Linux environment.

## **Save it in your Day 5 folder**

Open your terminal and run:

```
cd ~/Linux-Internship/Day-5-Linux
nano README.md
```

Paste the complete README content, then:

1. Press `Ctrl + O` to save.
2. Press `Enter` to confirm.
3. Press `Ctrl + X` to exit.

Verify:

```
ls -l README.md
```

When you're ready, I can help you create the remaining `process_notes.md` and `learning_log.md` and check your Day 5 GitHub submission.

Review Day 5 Linux submission
