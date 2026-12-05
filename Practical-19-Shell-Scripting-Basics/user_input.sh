#!/bin/bash
# Taking input from the user
read -p "Enter your name: " name
read -p "Enter first number: " x
read -p "Enter second number: " y

echo "Hello, $name!"
echo "$x + $y = $((x + y))"
echo "$x * $y = $((x * y))"
