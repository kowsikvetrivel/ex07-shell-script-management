#!/bin/bash
# Menu for file, user and group management tasks.
# Options 6 to 8 need a Linux system and sudo rights.

# Ask a question and store the answer in the variable "answer"
ask() {
    read -r -p "$1" answer || exit
    if [ -z "$answer" ]; then
        echo "Nothing entered."
        return 1
    fi
}

while true
do
    echo ""
    echo "SYSTEM MANAGEMENT MENU"
    echo "======================"
    echo "1. List files"
    echo "2. Create a file"
    echo "3. Process a file (count lines, words and bytes)"
    echo "4. Rename a file"
    echo "5. Delete a file"
    echo "6. Create a user"
    echo "7. Create a group"
    echo "8. Add user to group"
    echo "9. Exit"
    read -r -p "Enter your choice: " choice || exit

    case $choice in
        1)
            ls -l
            ;;
        2)
            ask "Enter filename to create: " || continue
            if [ -e "$answer" ]; then
                echo "'$answer' already exists."
            elif touch -- "$answer"; then
                echo "File '$answer' created."
            fi
            ;;
        3)
            ask "Enter filename to process: " || continue
            if [ -f "$answer" ]; then
                echo "Lines: $(wc -l < "$answer")"
                echo "Words: $(wc -w < "$answer")"
                echo "Bytes: $(wc -c < "$answer")"
            else
                echo "File '$answer' not found."
            fi
            ;;
        4)
            ask "Enter current filename: " || continue
            old=$answer
            ask "Enter new filename: " || continue
            if [ ! -f "$old" ]; then
                echo "File '$old' not found."
            elif [ -e "$answer" ]; then
                echo "'$answer' already exists."
            elif mv -- "$old" "$answer"; then
                echo "File '$old' renamed to '$answer'."
            fi
            ;;
        5)
            ask "Enter filename to delete: " || continue
            if [ ! -f "$answer" ]; then
                echo "File '$answer' not found."
            elif rm -f -- "$answer"; then
                echo "File '$answer' deleted."
            fi
            ;;
        6)
            ask "Enter username to create: " || continue
            if sudo useradd -m -- "$answer"; then
                echo "User '$answer' created."
            fi
            ;;
        7)
            ask "Enter group name to create: " || continue
            if sudo groupadd -- "$answer"; then
                echo "Group '$answer' created."
            fi
            ;;
        8)
            ask "Enter username: " || continue
            user=$answer
            ask "Enter group name: " || continue
            if sudo usermod -aG "$answer" -- "$user"; then
                echo "User '$user' added to group '$answer'."
            fi
            ;;
        9)
            echo "Exiting program!"
            exit
            ;;
        *)
            echo "Invalid choice. Try again!"
            ;;
    esac
done
