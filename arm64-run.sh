#!/bin/bash
# Run ARM64 executable

if [ $# -eq 0 ]; then
    echo "Usage: arm64-run <executable>"
    echo "Example: arm64-run hello"
    exit 1
fi

EXEC="$1"
if [ ! -f "$EXEC" ] && [ -f "$EXEC.o" ]; then
    echo "Note: Found $EXEC.o but not $EXEC"
    echo "Building first..."
    ~/bin/arm64-build "${EXEC%.o}.s" "$EXEC"
fi

if [ ! -f "$EXEC" ]; then
    echo "Error: Executable '$EXEC' not found!"
    exit 1
fi

echo "Running $EXEC..."
echo "----------------------------------------"
qemu-aarch64 "./$EXEC"
EXIT_CODE=$?
echo "----------------------------------------"
echo "Exit code: $EXIT_CODE"
