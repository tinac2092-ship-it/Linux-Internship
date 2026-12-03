#!/bin/bash

# Check whether a number is positive, negative or zero

read -p "Enter a number: " number

if [ "$number" -gt 0 ]
then
    echo "Positive number"
elif [ "$number" -lt 0 ]
then
    echo "Negative number"
else
    echo "Number is zero"
fi

# Display numbers using a for loop

echo "For loop output:"

for i in 1 2 3
do
    echo "Number: $i"
done

# Display numbers using a while loop

echo "While loop output:"

count=1

while [ "$count" -le 3 ]
do
    echo "Count: $count"
    count=$((count + 1))
done


