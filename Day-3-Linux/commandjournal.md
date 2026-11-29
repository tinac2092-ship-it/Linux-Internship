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
