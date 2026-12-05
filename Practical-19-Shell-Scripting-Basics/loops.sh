#!/bin/bash
# for and while loops
echo "--- for loop over a list ---"
for fruit in apple banana mango; do
    echo "Fruit: $fruit"
done

echo "--- for loop with a range ---"
for i in {1..5}; do
    echo "Number: $i"
done

echo "--- C-style for loop: squares ---"
for ((i = 1; i <= 5; i++)); do
    echo "$i squared = $((i * i))"
done

echo "--- while loop: countdown ---"
count=5
while [ $count -gt 0 ]; do
    echo "Countdown: $count"
    count=$((count - 1))
done
echo "Liftoff!"

echo "--- while loop: sum of 1 to 10 ---"
sum=0; n=1
while [ $n -le 10 ]; do
    sum=$((sum + n))
    n=$((n + 1))
done
echo "Sum = $sum"
