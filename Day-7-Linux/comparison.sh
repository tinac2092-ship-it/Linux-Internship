#!/bin/bash

a=10
b=5

if [ "$a" -gt "$b" ]
then
    echo "$a is greater than $b"
fi

if [ "$a" -ne "$b" ]
then
    echo "$a is not equal to $b"
fi

if [ "$a" -ge 10 ]
then
    echo "$a is greater than or equal to 10"
fi

