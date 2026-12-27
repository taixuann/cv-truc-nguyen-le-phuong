#!/usr/bin/env bash
set -euo pipefail

# Determine directory of this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "==> Compiling academic-cv.tex..."
pdflatex -interaction=nonstopmode academic-cv.tex

# Re-run once to ensure references and outlines are resolved
pdflatex -interaction=nonstopmode academic-cv.tex >/dev/null 2>&1 || true

echo "==> Generating named export: Truc-Nguyen-Le-Phuong_Academic-CV.pdf..."
cp -f academic-cv.pdf Truc-Nguyen-Le-Phuong_Academic-CV.pdf

echo "==> Successfully generated 2 PDF versions:"
echo "    1. academic-cv.pdf (internal name)"
echo "    2. Truc-Nguyen-Le-Phuong_Academic-CV.pdf (submission name)"
