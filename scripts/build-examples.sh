#!/bin/bash
# build-examples.sh
# Compile every example resume PDF in example/.
#
# Usage:
#   ./scripts/build-examples.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
EXAMPLE_DIR="$ROOT_DIR/example"

if ! command -v lualatex &> /dev/null; then
    echo "Error: lualatex is not installed or not in PATH"
    exit 1
fi

cd "$EXAMPLE_DIR"

shopt -s nullglob
examples=(jsonresume-*.tex)
if [ ${#examples[@]} -eq 0 ]; then
    echo "Error: no example TeX files found in $EXAMPLE_DIR"
    exit 1
fi

for tex in "${examples[@]}"; do
    pdf="${tex%.tex}.pdf"
    echo "Building $pdf..."
    lualatex --shell-escape --interaction=nonstopmode "$tex"
    lualatex --shell-escape --interaction=nonstopmode "$tex"
    if [ ! -f "$pdf" ]; then
        echo "Error: failed to build $pdf"
        exit 1
    fi
done

echo "Built ${#examples[@]} example PDFs"
