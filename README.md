# Capstone Interim Report: Flexible Tactile Sensing System

LaTeX source files for the RSE4018 Capstone Project Interim Report.

## 📋 Project Overview

This interim report documents progress on developing a flexible tactile sensing system for teaching lumbar spinal manipulation, providing real-time force and position feedback for physiotherapy training.

**Student:** Yugendren S/O Sooriya Moorthi (2201512)  
**Supervisor:** Dr. Tan Rui Zhen  
**Programme:** Robotics Systems Engineering (RSE)

---

## 🚀 Quick Start

### Prerequisites

- macOS with [Homebrew](https://brew.sh/) installed
- ~500MB disk space for LaTeX distribution

### 1. Install LaTeX (First-time setup)

```bash
# Run the setup script (installs BasicTeX + required packages)
./setup.sh
```

Or manually:
```bash
brew install --cask basictex
# Restart terminal, then:
sudo tlmgr update --self
sudo tlmgr install pgfgantt textpos pdflscape enumitem titlesec setspace parskip
```

### 2. Add Required Images

Place these files in the project root:
- `sit_logo_placeholder.png` - SIT logo for title page

Optional images go in `/images/` folder.

### 3. Build the PDF

```bash
./build.sh
```

The PDF will be generated and automatically opened.

---

## 📁 Project Structure

```
capstone_interim_report/
├── README.md                 # This file
├── interim_report.tex        # Main LaTeX source
├── build.sh                  # Build script (generates PDF)
├── setup.sh                  # First-time LaTeX setup
├── latex-packages.txt        # Required LaTeX packages list
├── .gitignore                # Git ignore rules
├── sit_logo_placeholder.png  # [ADD] SIT logo image
└── images/                   # Additional images
    └── README.md             # Image guidelines
```

---

## 🔧 Build Commands

| Command | Description |
|---------|-------------|
| `./setup.sh` | Install LaTeX and all required packages |
| `./build.sh` | Compile LaTeX and generate PDF |
| `./build.sh clean` | Remove all generated files |

---

## 📦 LaTeX Packages Used

See `latex-packages.txt` for the complete list. Key packages include:
- `pgfgantt` - Gantt chart generation
- `tikz` - Diagrams and figures
- `geometry` - Page layout
- `hyperref` - PDF links and TOC
- `xcolor` - Color definitions

---

## 🖼️ Adding Images

1. Place images in the `images/` directory
2. Reference in LaTeX:
   ```latex
   \begin{figure}[H]
       \centering
       \includegraphics[width=0.8\textwidth]{images/my_image.png}
       \caption{Description of image}
   \end{figure}
   ```

**Image formats:** PNG (diagrams), JPG (photos)  
**Recommended resolution:** 1200-2000px width

---

## 📝 Document Sections

1. **Introduction** - Background, problem statement, objectives
2. **Literature Survey** - Prior art, SpinalLog analysis
3. **Technical Design** - Sensing methodology, materials
4. **Current Progress** - 2×2 PoC results, A4 prototype status
5. **Planning** - Updated timeline, risk assessment
6. **Final Report Outline** - Tentative structure

---

## ⚠️ Troubleshooting

### "pdflatex not found"
Run `./setup.sh` or manually install BasicTeX.

### Missing package errors
```bash
sudo tlmgr install <package_name>
```

### Logo not appearing
Ensure `sit_logo_placeholder.png` is in the project root (same folder as `.tex` file).

---

## 📄 License

Academic use only. © 2026 Singapore Institute of Technology
