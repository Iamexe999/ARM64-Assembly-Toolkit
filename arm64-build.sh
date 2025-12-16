#!/bin/bash
# Build ARM64 assembly file

if [ $# -eq 0 ]; then
    echo "Usage: arm64-build <file.s> [output_name]"
    echo "Example: arm64-build hello.s"
    exit 1
fi

INPUT="$1"
if [ ! -f "$INPUT" ] && [ -f "$INPUT.s" ]; then
    INPUT="$INPUT.s"
fi

if [ ! -f "$INPUT" ]; then
    echo "Error: File '$1' not found!"
    exit 1
fi

OUTPUT="${2:-${INPUT%.s}}"

echo "Building $INPUT..."
aarch64-linux-gnu-as -g -o "$OUTPUT.o" "$INPUT"

echo "Linking..."
aarch64-linux-gnu-ld -o "$OUTPUT" "$OUTPUT.o"

echo "Built: $OUTPUT"
