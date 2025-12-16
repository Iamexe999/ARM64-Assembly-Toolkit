#!/bin/bash
# ARM64 Assembly Toolkit
# Main dispatcher - smart and user-friendly

# If no arguments, show help
if [ $# -eq 0 ]; then
    echo "ARM64 Assembly Toolkit"
    echo ""
    echo "Quick start:"
    echo "  arm64 hello.s          # Build and run hello.s"
    echo "  arm64 new demo         # Create demo.s template"
    echo ""
    echo "Full commands:"
    echo "  arm64 <file.s>         # Build and run (smart default)"
    echo "  arm64 build <file.s>   # Just build"
    echo "  arm64 run <file>       # Just run executable"
    echo "  arm64 clean <file>     # Remove .o and executable"
    echo "  arm64 new <name>       # Create new .s file"
    echo "  arm64 help             # Show this message"
    echo ""
    echo "Examples:"
    echo "  arm64 new calculator"
    echo "  arm64 calculator.s"
    echo "  arm64 clean calculator.s"
    exit 0
fi

# Check if first argument is a file that exists
if [ -f "$1" ] || [ -f "$1.s" ]; then
    # It's a file, build and run it
    ~/bin/arm64-build "$1" && ~/bin/arm64-run "${1%.s}"
else
    # It's a command, handle it
    case "$1" in
        build|compile)
            ~/bin/arm64-build "${@:2}"
            ;;
        run|execute)
            ~/bin/arm64-run "${@:2}"
            ;;
        new|create)
            ~/bin/arm64-new "${@:2}"
            ;;
        clean|remove)
            ~/bin/arm64-clean "${@:2}"
            ;;
        help|--help|-h)
            cat $0 | head -30
            ;;
        *)
            echo "Unknown command: $1"
            echo "Try: arm64 help"
            exit 1
            ;;
    esac
fi