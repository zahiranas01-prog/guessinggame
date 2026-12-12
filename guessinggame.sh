#!/bin/bash

# Count regular files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the number of files
correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Continue until the user guesses correctly
while true
do
    read -p "Enter your guess: " guess

    # Make sure the input is a non-negative integer
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid non-negative number."
        continue
    fi

    if [ "$guess" -lt "$correct" ]
    then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct" ]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
