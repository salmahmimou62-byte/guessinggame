#!/bin/bash

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

check_guess() {
    if [[ $guess -lt $number ]]
    then
        echo "Your guess is too low!"
    elif [[ $guess -gt $number ]]
    then
        echo "Your guess is too high!"
    else
        echo "Congratulations! Your guess is correct!"
        return 0
    fi
    return 1
}

number=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -p "Enter your guess: " guess

    if ! [[ $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    else
        if check_guess
        then
            break
        fi
    fi
done

echo "Thank you for playing!"
echo "Game completed successfully."
