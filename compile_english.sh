#!/bin/bash
# Updated compilation script for UNIPORT English Mock PDFs

# Check for xelatex
if ! command -v xelatex &> /dev/null; then
    echo "Error: xelatex could not be found. Please install texlive-xetex."
    exit 1
fi

# Array of TeX files to compile
FILES=("uniport_english_mock.tex" "uniport_english_past_questions.tex")

for FILE in "${FILES[@]}"; do
    BASENAME=$(basename "$FILE" .tex)
    echo "Compiling $FILE..."

    # Run xelatex twice for stability
    xelatex -interaction=nonstopmode "$FILE"
    xelatex -interaction=nonstopmode "$FILE"

    # Check if PDF was generated
    if [ -f "$BASENAME.pdf" ]; then
        echo "PDF $BASENAME.pdf generated successfully."
    else
        echo "PDF generation for $BASENAME.pdf failed. Check $BASENAME.log for details."
        exit 1
    fi
done

# Clean up temporary build artifacts
echo "Cleaning up temporary build artifacts..."
rm -f *.aux *.log *.out

echo "All tasks completed."
