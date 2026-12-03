# Day 7 – Bash Scripting Command Journal

## 1. Directory Setup

```bash
cd ~/Linux-Internship
mkdir -p Day-7-Linux
cd Day-7-Linux
mkdir -p screenshots
touch README.md command-journal.md
pwd
ls -R
```

## 2. Creating and Running Scripts

```bash
nano hello.sh
cat hello.sh
bash hello.sh
```

## 3. Variables and User Input

```bash
nano variables.sh
bash variables.sh

nano input.sh
bash input.sh
```

## 4. Arguments and Exit Codes

```bash
nano arguments.sh
bash arguments.sh apple mango
bash arguments.sh Linux Bash Scripting

nano exitcode.sh
bash exitcode.sh
echo $?

bash -c 'exit 1'
echo $?
```

## 5. Conditions and Comparisons

```bash
nano if-condition.sh
bash if-condition.sh

nano if-else.sh
bash if-else.sh

nano number-check.sh
bash number-check.sh

nano comparison.sh
bash comparison.sh

nano file-check.sh
```

## 6. Loops

```bash
nano for-loop.sh
bash for-loop.sh

nano while-loop.sh
bash while-loop.sh

nano conditions-loops.sh
bash conditions-loops.sh
```

## 7. Script Permissions

```bash
ls -l conditions-loops.sh
chmod +x conditions-loops.sh
./conditions-loops.sh

chmod +x practice.sh
./practice.sh apple mango
```

## 8. Automated Backup Project

```bash
mkdir -p sample-data

echo "Linux learning notes" > sample-data/notes.txt
echo "Bash scripting practice" > sample-data/practice.txt

ls sample-data

nano backup.sh
chmod +x backup.sh
./backup.sh
```

## 9. Backup Verification and Testing

```bash
tree
tree backups

cat sample-data/notes.txt
cat backups/backup-2026-12-03/notes.txt

echo $?

mv sample-data sample-data-old
./backup.sh
echo $?

mv sample-data-old sample-data
```

## 10. Final Verification

```bash
ls -l backup.sh
ls -l practice.sh
tree
```


