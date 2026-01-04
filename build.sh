#!/bin/bash
# ============================================
# LaTeX Build Script for Interim Report
# ============================================

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Change to script directory
cd "$(dirname "$0")"

echo -e "${YELLOW}=== Capstone Interim Report Build Script ===${NC}"
echo ""

# Check if pdflatex is installed
if ! command -v pdflatex &> /dev/null; then
    echo -e "${RED}ERROR: pdflatex not found!${NC}"
    echo ""
    echo "Please install a LaTeX distribution first:"
    echo ""
    echo "  Option 1 (Recommended - smaller ~100MB):"
    echo "    brew install --cask basictex"
    echo "    # Then run: sudo tlmgr update --self && sudo tlmgr install pgfgantt pdflscape textpos"
    echo ""
    echo "  Option 2 (Full installation ~4GB):"
    echo "    brew install --cask mactex"
    echo ""
    echo "After installation, restart your terminal and run this script again."
    exit 1
fi

# Check for required LaTeX packages (attempt to install if missing)
echo -e "${YELLOW}Checking LaTeX packages...${NC}"
PACKAGES_NEEDED=("pgfgantt" "pdflscape" "textpos" "pgf" "xcolor" "caption" "float" "geometry" "hyperref" "longtable" "multirow" "enumitem" "titlesec" "setspace" "parskip")

for pkg in "${PACKAGES_NEEDED[@]}"; do
    if ! kpsewhich ${pkg}.sty &> /dev/null 2>&1; then
        echo -e "${YELLOW}Installing missing package: ${pkg}${NC}"
        sudo tlmgr install $pkg 2>/dev/null || echo -e "${RED}Could not install $pkg - may already be included${NC}"
    fi
done

# Check for SIT logo
if [ ! -f "images/sit_logo_placeholder.png" ]; then
    echo -e "${YELLOW}WARNING: sit_logo_placeholder.png not found in images/!${NC}"
    echo "  Please add your SIT logo image to the images/ directory."
    echo "  The file should be named: sit_logo_placeholder.png"
    echo ""
fi

# Build the PDF (run twice for TOC and references)
echo -e "${GREEN}Building PDF...${NC}"
echo ""

# First pass
pdflatex -interaction=nonstopmode interim_report.tex > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo -e "${RED}First pass had errors. Running with full output...${NC}"
    pdflatex -interaction=nonstopmode interim_report.tex
    exit 1
fi

# Second pass (for TOC, references)
pdflatex -interaction=nonstopmode interim_report.tex > /dev/null 2>&1

# Clean up auxiliary files
echo -e "${YELLOW}Cleaning up auxiliary files...${NC}"
rm -f *.aux *.log *.out *.toc *.lof *.lot *.fls *.fdb_latexmk

# Check if PDF was created
if [ -f "interim_report.pdf" ]; then
    echo ""
    echo -e "${GREEN}✓ Success! PDF generated: interim_report.pdf${NC}"
    echo ""
    
    # Open the PDF (macOS)
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo -e "${YELLOW}Opening PDF...${NC}"
        open interim_report.pdf
    fi
else
    echo -e "${RED}✗ Failed to generate PDF. Check for LaTeX errors above.${NC}"
    exit 1
fi
