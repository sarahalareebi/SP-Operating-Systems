#!/bin/bash

# Feature 3 - Praise
# Text Input and Basic Counting

# Allow the user to enter multiple lines of text
enter_text() {
    echo "Enter your text. Press Ctrl+D on a new line when finished:"
    cat > input.txt
    echo "Text saved successfully."
}

# Allow the user to load a text file
load_file() {
    echo "Enter the filename:"
    read -r filename

    if [ -f "$filename" ]; then
        cp "$filename" input.txt
        echo "File loaded successfully."
    else
        echo "File not found."
    fi
}

# Count words
count_words() {
    echo "Number of words:"
    wc -w < input.txt
}

# Count characters
count_characters() {
    echo "Number of characters:"
    wc -m < input.txt
}

# Count lines
count_lines() {
    echo "Number of lines:"
    awk 'END { print NR }' input.txt
}

run_counter() {
    if [ -f input.txt ]; then
        "$1"
    else
        echo "Enter text or load a file first."
    fi
}

main() {
    while true; do
        echo
        echo "Text Counter"
        echo "1. Enter text"
        echo "2. Load a text file"
        echo "3. Count words"
        echo "4. Count characters"
        echo "5. Count characters without whitespace"
        echo "6. Count sentences"
        echo "7. Count paragraphs"
        echo "8. Count lines"
        echo "9. Exit"
        printf "Choose an option: "

        if ! read -r choice; then
            break
        fi

        case "$choice" in
            1) enter_text ;;
            2) load_file ;;
            3) run_counter count_words ;;
            4) run_counter count_characters ;;
            5) run_counter count_without_spaces ;;
            6) run_counter count_sentences ;;
            7) run_counter count_paragraphs ;;
            8) run_counter count_lines ;;
            9) break ;;
            *) echo "Invalid option. Choose a number from 1 to 9." ;;
        esac
    done
}
