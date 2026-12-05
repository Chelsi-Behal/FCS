#!/bin/bash
# Run from the practical folder:  ./text_processing.sh
run() { echo "\$ $1"; eval "$1"; echo; }
cd "$(dirname "$0")" || exit 1
F=employees.csv

echo "===== grep ====="
run "grep CSE $F"
run "grep -n Rohan $F"
run "grep -c CSE $F"
run "grep -v CSE $F"
run "grep -i 'ece' $F"

echo "===== wc ====="
run "wc -l $F"
run "wc -w $F"
run "wc -c $F"

echo "===== sort and uniq ====="
run "tail -n +2 $F | sort -t, -k4 -n"
run "tail -n +2 $F | sort -t, -k4 -nr | head -n 3"
run "tail -n +2 $F | sort | uniq"
run "tail -n +2 $F | sort | uniq -c"
run "cut -d, -f3 $F | tail -n +2 | sort | uniq -c"

echo "===== cut ====="
run "cut -d, -f2 $F"
run "cut -d, -f2,4 $F"

echo "===== awk ====="
run "awk -F, 'NR>1 {print \$2, \$4}' $F"
run "awk -F, 'NR>1 && \$4>50000 {print \$2}' $F"
run "awk -F, 'NR>1 {sum+=\$4} END {print \"Total salary:\", sum}' $F"
run "awk -F, 'NR>1 {sum+=\$4; n++} END {print \"Average salary:\", sum/n}' $F"

echo "===== sed ====="
run "sed 's/CSE/Computer Science/' $F"
run "sed -n '2,4p' $F"
run "sed '/ME/d' $F"
run "sed 's/,/ | /g' $F | head -n 3"
