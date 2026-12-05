#!/bin/bash
# Variables, command substitution and arithmetic
name="Linux"
version=22
echo "Operating system : $name"
echo "Version          : $version"

today=$(date +%Y-%m-%d)
echo "Today's date     : $today"
echo "Current user     : $(whoami)"

a=10
b=3
echo "Sum        : $((a + b))"
echo "Difference : $((a - b))"
echo "Product    : $((a * b))"
echo "Quotient   : $((a / b))"
echo "Remainder  : $((a % b))"
