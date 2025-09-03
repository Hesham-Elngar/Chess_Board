#!/bin/bash

# Function to get board size
size_of_board() {
    echo "╔══════════════════════════════════════╗"
    echo "║        Chess Board Generator         ║"
    echo "╚══════════════════════════════════════╝"
    echo ""
    read -p "Enter the size of the chess board (square): " size

    # Validate input
    while ! [[ "$size" =~ ^[0-9]+$ ]] || [ "$size" -le 0 ]; do
        echo "❌ Input should be a positive integer. Please try again."
        read -p "Enter the size of the chess board (square): " size
    done
}

# Clear screen and show header
clear
echo "╔══════════════════════════════════════╗"
echo "║        Chess Board Generator         ║"
echo "╚══════════════════════════════════════╝"
echo ""

# Get board size
size_of_board

echo ""
echo "✅ Board size is $size x $size"
echo ""

# Define colors (using brighter, more distinct colors)
WHITE="\e[107m"   # Bright white
BLACK="\e[40m"    # Black
RESET="\e[0m"     # Reset

# Add column labels (letters)
echo -n "   "
for ((col=1; col<=size; col++)); do
    letter=$(printf "\x$(printf %x $((64+col)))")
    echo -n " $letter "
done
echo ""

# Draw the chess board
for ((row=1; row<=size; row++)); do
    # Add row number
    printf "%2d " $row

    for ((col=1; col<=size; col++)); do
        # Determine cell color (alternating pattern)
        if [ $(((row + col) % 2)) -eq 0 ]; then
            echo -ne "${WHITE}   ${RESET}"
        else
            echo -ne "${BLACK}   ${RESET}"
        fi
    done
    echo ""
done

echo ""
echo "╔══════════════════════════════════════╗"
echo "║          Board Complete!             ║"
