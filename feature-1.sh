#!/bin/bash

# Feature 1 - Basic Text Analysis

if [ $# -gt 0 ]; then
    filename="$1"
else
    echo "Enter the file name:"
    read -r filename
fi

if [ ! -f "$filename" ]; then
    echo "File not found."
    exit 1
fi

echo "===== BASIC TEXT ANALYSIS ====="

echo "Words: $(wc -w < "$filename")"
echo "Characters: $(wc -m < "$filename")"
echo "Sentences: $(grep -oE '[.!?]+' "$filename" | wc -l)"
echo "Paragraphs: $(awk 'BEGIN {RS=""} END {print NR+0}' "$filename")"
echo "Lines: $(wc -l < "$filename")"