#!/bin/bash
# ============================================
# LaTeX Setup Script for Capstone Report
# Run this once to install LaTeX on macOS
# ============================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   LaTeX Setup for Capstone Interim Report  ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}"
echo ""

# Check for Homebrew
if ! command -v brew &> /dev/null; then
    echo -e "${RED}ERROR: Homebrew not found!${NC}"
    echo "Install Homebrew first: https://brew.sh"
    echo ""
    echo '  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
    exit 1
fi

# Check if LaTeX is already installed
if command -v pdflatex &> /dev/null; then
    echo -e "${GREEN}✓ LaTeX (pdflatex) is already installed${NC}"
    LATEX_VERSION=$(pdflatex --version | head -n 1)
    echo "  $LATEX_VERSION"
    echo ""
else
    echo -e "${YELLOW}Installing BasicTeX via Homebrew...${NC}"
    echo "This may take a few minutes (~100MB download)"
    echo ""
    
    brew install --cask basictex
    
    if [ $? -ne 0 ]; then
        echo -e "${RED}Failed to install BasicTeX${NC}"
        exit 1
    fi
    
    # Add TeX Live to PATH for this session
    export PATH="/Library/TeX/texbin:$PATH"
    
    echo ""
    echo -e "${GREEN}✓ BasicTeX installed successfully${NC}"
    echo ""
    echo -e "${YELLOW}IMPORTANT: Restart your terminal after this script completes!${NC}"
    echo ""
fi

# Ensure tlmgr is available
if ! command -v tlmgr &> /dev/null; then
    export PATH="/Library/TeX/texbin:$PATH"
fi

# Update tlmgr
echo -e "${YELLOW}Updating TeX Live package manager...${NC}"
sudo tlmgr update --self 2>/dev/null

# Install required packages from latex-packages.txt
echo ""
echo -e "${YELLOW}Installing required LaTeX packages...${NC}"

PACKAGES=(
    pgfgantt
    pdflscape
    textpos
    enumitem
    titlesec
    setspace
    parskip
    xcolor
    float
    caption
    longtable
    multirow
    pgf
    hyperref
)

for pkg in "${PACKAGES[@]}"; do
    echo -n "  Installing $pkg... "
    sudo tlmgr install $pkg 2>/dev/null
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}done${NC}"
    else
        echo -e "${YELLOW}skipped (may be included in base)${NC}"
    fi
done

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║          Setup Complete!                   ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${NC}"
echo ""
echo "Next steps:"
echo "  1. Restart your terminal (if LaTeX was just installed)"
echo "  2. Add your SIT logo as 'sit_logo_placeholder.png'"
echo "  3. Run ./build.sh to generate the PDF"
echo ""
