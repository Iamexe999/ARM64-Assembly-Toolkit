#!/bin/bash
# Create new ARM64 assembly file

if [ $# -eq 0 ]; then
    echo "Usage: arm64-new <filename>"
    echo "Example: arm64-new hello"
    exit 1
fi

FILENAME="${1%.s}.s"  # Ensure .s extension

if [ -f "$FILENAME" ]; then
    echo "Warning: $FILENAME already exists!"
    read -p "Overwrite? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Cancelled."
        exit 0
    fi
fi

// ARM64 Assembly: $(basename $FILENAME)
// Created: $(date)

.global _start
.align 2

.text
_start:
    // Your code here
    
    // Example: Exit with code 42
    mov x0, #42
    mov x8, #93     // syscall: exit
    svc #0

.data
// Data section
message:
    .asciz "Hello, ARM64!\n"
EOF2

echo "Created: $FILENAME"
echo "To run: arm64 $FILENAME"
