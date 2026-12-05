#!/bin/bash
# if / elif / else  -  usage: ./conditions.sh [number]
if [ -n "$1" ]; then
    num=$1
else
    read -p "Enter a number: " num
fi

# validate: integer only
if ! [[ "$num" =~ ^-?[0-9]+$ ]]; then
    echo "Please enter a valid integer."
    exit 1
fi

if [ "$num" -gt 0 ]; then
    echo "$num is positive"
elif [ "$num" -lt 0 ]; then
    echo "$num is negative"
else
    echo "The number is zero"
fi

if [ $((num % 2)) -eq 0 ]; then
    echo "$num is even"
else
    echo "$num is odd"
fi

# File test
file="/etc/passwd"
if [ -f "$file" ]; then
    echo "$file exists and is a regular file"
else
    echo "$file does not exist"
fi
