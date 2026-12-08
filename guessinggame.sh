#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the total number of files
total_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Initialize the guess
guess=0

# Continue until the correct answer is found
while [ "$guess" -ne "$total_files" ]; do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."
    elif [ "$guess" -lt "$total_files" ]; then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$total_files" ]; then
        echo "Your guess is too high. Try again!"
    fi
done

echo "Congratulations! You guessed correctly!"
echo "There are $total_files files in this directory."
