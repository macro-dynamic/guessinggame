#!/bin/bash

# Guessing Game - Guess the number of files in the current directory

# Function to count files in the current directory
count_files() {
    ls -1 | wc -l
}

# Main game function
play_game() {
    local correct_count=$(count_files)
    local guess=-1
    
    echo "Welcome to the File Guessing Game!"
    echo "=================================="
    echo "How many files are in the current directory?"
    echo ""
    
    # Loop until the user guesses correctly
    while [ "$guess" -ne "$correct_count" ]; do
        echo -n "Enter your guess: "
        read guess
        
        # Validate that input is a number
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
            continue
        fi
        
        # Check if guess is correct, too low, or too high
        if [ "$guess" -eq "$correct_count" ]; then
            echo ""
            echo "🎉 Congratulations! You got it right!"
            echo "The correct number of files in the current directory is: $correct_count"
            echo "You are a true file-counting master!"
        elif [ "$guess" -lt "$correct_count" ]; then
            echo "Your guess is too LOW. Try again!"
            echo ""
        else
            echo "Your guess is too HIGH. Try again!"
            echo ""
        fi
    done
}

# Run the game
play_game
