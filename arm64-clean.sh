#!/bin/bash
# Clean generated files

if [ $# -eq 0 ]; then
    echo "Usage: arm64-clean <filename>"
    echo "Example: arm64-clean hello"
    exit 1
fi

BASE="${1%.s}"
BASE="${BASE%.o}"

echo "🧹 Cleaning up..."
rm -f "$BASE.o" "$BASE" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Removed: $BASE.o, $BASE"
else
    echo "No files to clean for: $BASE"
fi
