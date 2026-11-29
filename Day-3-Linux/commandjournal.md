Day 3 Command Journal: Reading, Editing and Searching Text
Setup
bash
mkdir -p ~/Linux-Internship/Day-3-Linux/screenshots
cd ~/Linux-Internship/Day-3-Linux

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
Hour 1: Read text
bash
cat app.log              # show all
nl app.log               # show with line numbers
head -n 3 app.log        # first 3 lines
tail -n 3 app.log        # last 3 lines
wc -l app.log            # count lines: 8
sort app.log             # arrange alphabetically
sort app.log | uniq -c   # count repeated lines
less app.log             # scroll; press q to quit
Hours 2-3: Edit and search
bash
cp app.log notes.txt     # copy the log
nano notes.txt           # edit; Ctrl+O, Enter, Ctrl+X
grep "ERROR" app.log     # find error lines
grep -n "ERROR" app.log  # with line numbers
grep -i "error" app.log  # ignore capital letters
find . -name "*.log"     # find log files

grep searches inside files; find searches for files.

Hour 4: Pipes and redirection
bash
grep "ERROR" app.log | wc -l          # pipe: count error lines (3)
grep "ERROR" app.log > errors.txt     # write (replaces)
grep "WARNING" app.log >> errors.txt  # add to the end
ls missing.txt 2> problem.txt         # save the error message
cat errors.txt problem.txt            # check both files
Hour 5: Lab (analyze the log)
bash
grep -c "INFO" app.log       # 4
grep -c "WARNING" app.log    # 1
grep -c "ERROR" app.log      # 3
grep "ERROR" app.log | sort | uniq -c | sort -nr

Expected: Database connection failed 2 times, Payment timeout 1 time.

Hour 6: Report and submit
bash
nano report.md           # commands, findings, learning
cd ~/Linux-Internship
git add Day-3-Linux
git commit -m "Add Day 3 log analysis"
git push
