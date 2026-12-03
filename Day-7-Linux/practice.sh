#!/bin/bash

# Accept user input
read -p "Enter your name: " name

echo "Hello, $name"

# Display positional arguments
echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "Total arguments: $#"
echo "All arguments: $@"

# Successful execution
exit 0



