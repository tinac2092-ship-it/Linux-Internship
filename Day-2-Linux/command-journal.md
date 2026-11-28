## Hour 5 Command Log
Here's your command journal for the whole day. Copy the **whole block**, paste it at the `$` prompt and press **Enter**. It **replaces** what's in `command-journal.md`, so copy out any notes you typed there first.

```bash
cd /home/clementina/Linux-Internship/Day-2-Linux
cat > command-journal.md << 'EOF'
# Day 2 Command Journal

## Hour 1: Paths and Navigation
- mkdir -p : made folders
- cd : changed folder
- cd .. : went up one level
- pwd : showed my current folder
- ls, ls -l : listed files, with details
- sudo apt install tree : installed tree
- tree : showed the folder structure

## Hours 2-3: Files and Folders
- touch : made an empty file
- cp : copied a file
- cp -r : copied a folder
- mv : renamed or moved a file
- file : showed the file type
- stat : showed file details
- rm -i : deleted a file after asking
- rmdir : removed an empty folder

## Hour 4: Hidden Files and Wildcards
- ls -a : showed hidden files
- ls *.log : listed all .log files
- ls file?.log : matched one character
- ls file[12].log : matched 1 or 2
- echo "Hello Linux" > notes.txt : wrote text to a file
- cat : showed file contents

## Hour 5: Lab
- mkdir -p sample-project : made the project folder
- touch intro.txt photo.png app.log : made sample files
- mkdir -p docs images logs : made folders
- mv : moved each file into its folder
- tree > ../folder-tree.txt : saved the folder tree
EOF
cat command-journal.md
```

The last line shows the saved journal so you can check it.

If you've seen **Tab** complete a name, add this line under Hour 4 in your journal:
`- Tab key : completed a file nam:e`
