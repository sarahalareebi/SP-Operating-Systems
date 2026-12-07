#!/bin/bash

cd "$(dirname "$0")" || exit 1

while true; do
    echo "================================"
    echo "   WORD AND CHARACTER COUNTER"
    echo "================================"
    echo "1. Basic Text Analysis"
    echo "2. Advanced Word Analysis"
    echo "3. Manual Text Input"
    echo "4. Search for a Word"
    echo "5. Exit"

    read -r -p "Enter your choice: " choice

    case "$choice" in
        1)
            bash feature-1.sh
            ;;
        2)
            bash feature-2.sh
            ;;
        3)
            echo "Enter your text:"
            read -r text

            tempfile=$(mktemp) || exit 1
            printf '%s' "$text" > "$tempfile"

            bash feature-1.sh "$tempfile"
            printf '%s\n' "$tempfile" | bash feature-2.sh

            rm -f "$tempfile"
            ;;
        4)
            read -r -p "Enter the file name: " filename

            if [ -f "$filename" ]; then
                read -r -p "Enter a word to search: " word

                if [ -n "$word" ]; then
                    count=$(grep -oiwF -- "$word" "$filename" | wc -l)
                    echo "Occurrences: $count"
                else
                    echo "Please enter a word."
                fi
            else
                echo "File not found."
            fi
            ;;
        5)
            echo "Thank you for using our program!"
            exit 0
            ;;
        *)
            echo "Invalid choice. Try again."
            ;;
    esac

    echo ""
done