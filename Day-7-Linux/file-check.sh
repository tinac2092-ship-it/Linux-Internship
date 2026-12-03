#!/bin/bash

if [ -d "screenshots" ]
then
    echo "Screenshots directory exists"
else
    echo "Screenshots directory not found"
fi

if [ -f "variables.sh" ]
then
    echo "Variables file exists"
else
    echo "Variables file not found"
fi

