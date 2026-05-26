#!/bin/bash
# Updated compilation script for UNIPORT English Mock PDF

# Run xelatex twice for stability
xelatex -interaction=nonstopmode uniport_english_mock.tex
xelatex -interaction=nonstopmode uniport_english_mock.tex

# Clean up temporary build artifacts
if [ -f "uniport_english_mock.pdf" ]; then
    echo "PDF generated successfully. Cleaning up..."
    rm -f uniport_english_mock.aux uniport_english_mock.log uniport_english_mock.out
else
    echo "PDF generation failed. Check uniport_english_mock.log for details."
    exit 1
fi
