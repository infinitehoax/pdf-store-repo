---
name: latex-formula-sheet
description: >
  Create beautiful, print-ready PDF formula/reference sheets using XeLaTeX with a
  modern Poppins font, color-coded multi-column layout, and tcolorbox section cards.
  Use this skill whenever the user asks for a formula sheet, cheat sheet, reference
  card, study sheet, or summary sheet — especially for academic subjects like physics,
  chemistry, mathematics, or any content that benefits from a compact multi-column
  reference layout. Also trigger when the user says things like "turn this into a PDF
  sheet", "make a printable reference", "save this as a study guide", or "I want a
  nice PDF for my classmates". This skill produces a distinctive, high-quality aesthetic:
  Poppins custom font, rotating 5-color section headers, 2 or 3-column grid, formula
  bullet lists, and highlighted hack/trap boxes inline with content.
---
 
# LaTeX Formula Sheet Skill
 
Produces a polished, print-ready A4 PDF with:
- **Font**: Poppins (Google Font, available on this system at `/usr/share/fonts/truetype/google-fonts/`)
- **Layout**: 2-column `multicol` (default), breathable margins, A4
- **Sections**: Color-coded `tcolorbox` headers cycling through 5 accent colors
- **Formulas**: Bullet lists with markers, nested sub-items, and display-math `\[ ... \]` for key formulas
- **Hacks/Traps**: Inline colored tcolorboxes — green for hacks, orange for traps — placed immediately after the relevant section
- **Section banners**: Full-width dark blue banners separating major subject areas
- **Compiler**: XeLaTeX (always use `xelatex`, not `pdflatex`)
---
 
## Core Philosophy
 
> **Do not cram. Do not jam-pack. Faithfully reproduce the content as written.**
 
- Use `11pt` font size as the default. Do NOT reduce to `9pt` or `10pt` unless the user explicitly asks.
- Use generous `itemsep` (5pt+), `topsep` (4pt+), and `\vspace` between sections.
- Allow content to flow across as many pages as needed — 6, 8, or 10 pages is fine and expected.
- Display-math (`\[ ... \]`) should be used for all standalone formulas, not inline.
- Do NOT abbreviate or shorten content from the source document.
- Sub-items (sflist) should use their own lines and spacing, not be crammed inline.
---
 
## Workflow
 
1. **Parse the content** — identify sections, formulas, sub-items, hacks, traps, and any special closing note.
2. **Write the `.tex` file** to `/home/claude/<slug>.tex` using the template below.
3. **Compile** with `xelatex -interaction=nonstopmode <file>.tex` (run twice for stability).
4. **Copy** the PDF to `/mnt/user-data/outputs/<Title>.pdf`.
5. **Present** with `present_files`.
---
 
## Color Palette
 
```latex
\definecolor{jambblue}{HTML}{1A237E}
\definecolor{accentgreen}{HTML}{00695C}
\definecolor{accentorange}{HTML}{E65100}
\definecolor{accentpurple}{HTML}{4A148C}
\definecolor{accentred}{HTML}{B71C1C}
\definecolor{sectionbg1}{HTML}{E8EAF6}
\definecolor{sectionbg2}{HTML}{E0F2F1}
\definecolor{sectionbg3}{HTML}{FFF3E0}
\definecolor{sectionbg4}{HTML}{F3E5F5}
\definecolor{sectionbg5}{HTML}{FCE4EC}
\definecolor{hackbg}{HTML}{F1F8E9}
\definecolor{hackborder}{HTML}{558B2F}
\definecolor{trapbg}{HTML}{FFF3E0}
\definecolor{trapborder}{HTML}{E65100}
```
 
| Section # mod 5 | fg color      | bg color    |
|-----------------|---------------|-------------|
| 1, 6, 11 ...    | jambblue      | sectionbg1  |
| 2, 7, 12 ...    | accentgreen   | sectionbg2  |
| 3, 8, 13 ...    | accentorange  | sectionbg3  |
| 4, 9, 14 ...    | accentpurple  | sectionbg4  |
| 0, 5, 10 ...    | accentred     | sectionbg5  |
 
---
 
## Full LaTeX Template
 
```latex
%! TEX program = xelatex
\documentclass[11pt,a4paper]{article}
 
\usepackage{fontspec}
\setmainfont{Poppins}[
  UprightFont    = *-Regular,
  BoldFont       = *-Bold,
  ItalicFont     = *-Italic,
  BoldItalicFont = *-BoldItalic,
  Path           = /usr/share/fonts/truetype/google-fonts/,
  Extension      = .ttf
]
\usepackage{unicode-math}
\usepackage[a4paper, top=2cm, bottom=2cm, left=1.8cm, right=1.8cm, columnsep=1.2cm]{geometry}
\usepackage{multicol}
\usepackage[dvipsnames,svgnames,table]{xcolor}
 
% --- paste all \definecolor lines here ---
 
\usepackage{tcolorbox}
\tcbuselibrary{skins, breakable, most}
\usepackage{tikz}
\usepackage{amsmath, amssymb}
\usepackage{enumitem}
\usepackage{parskip}
\usepackage{microtype}
\setlength{\parindent}{0pt}
\setlength{\parskip}{4pt}
 
% Section header box
\newcounter{seccnt}
\newcommand{\secbox}[3]{%
  \stepcounter{seccnt}
  \vspace{6pt}
  \begin{tcolorbox}[
    enhanced, colback=#3, colframe=#2, boxrule=0pt, leftrule=5pt,
    arc=4pt, left=8pt, right=6pt, top=5pt, bottom=5pt,
  ]
  {\color{#2}\small\bfseries #1}
  \end{tcolorbox}%
  \vspace{2pt}
}
 
% Formula list
\newenvironment{flist}{%
  \begin{itemize}[leftmargin=14pt, itemsep=5pt, topsep=4pt, parsep=0pt,
    label={\color{jambblue}$\blacktriangleright$}]
}{\end{itemize}\vspace{4pt}}
 
% Sub-item list
\newenvironment{sflist}{%
  \begin{itemize}[leftmargin=16pt, itemsep=3pt, topsep=3pt, parsep=0pt,
    label={\color{gray!70}$\bullet$}]
}{\end{itemize}}
 
\newcommand{\fitem}{\item}
 
% Hack box — green, place AFTER the flist it relates to
\newcommand{\hackbox}[1]{%
  \vspace{4pt}
  \begin{tcolorbox}[enhanced, colback=hackbg, colframe=hackborder,
    boxrule=1pt, arc=3pt, left=8pt, right=6pt, top=4pt, bottom=4pt]
  {\color{hackborder}\small\bfseries HACK:} \small #1
  \end{tcolorbox}
  \vspace{2pt}
}
 
% Trap box — orange, place AFTER the flist it relates to
\newcommand{\trapbox}[1]{%
  \vspace{4pt}
  \begin{tcolorbox}[enhanced, colback=trapbg, colframe=trapborder,
    boxrule=1pt, arc=3pt, left=8pt, right=6pt, top=4pt, bottom=4pt]
  {\color{trapborder}\small\bfseries TRAP:} \small #1
  \end{tcolorbox}
  \vspace{2pt}
}
 
\begin{document}
\pagestyle{empty}
 
% TITLE BANNER
\begin{tcolorbox}[enhanced, colback=jambblue, colframe=jambblue, arc=8pt,
  boxrule=0pt, left=14pt, right=14pt, top=12pt, bottom=12pt]
\begin{center}
  {\color{white}\LARGE\bfseries YOUR TITLE HERE}\\[5pt]
  {\color{white!75!jambblue}\normalsize Subtitle or tagline here}
\end{center}
\end{tcolorbox}
 
\vspace{10pt}
\begin{multicols}{2}
 
% MAJOR SECTION BANNER
\begin{tcolorbox}[enhanced, colback=jambblue, colframe=jambblue, arc=5pt,
  boxrule=0pt, left=10pt, right=10pt, top=6pt, bottom=6pt]
{\color{white}\normalsize\bfseries SECTION I: YOUR SECTION NAME}
\end{tcolorbox}
 
\secbox{1. Subsection Title}{jambblue}{sectionbg1}
\begin{flist}
  \fitem \textbf{Formula name:} $your = formula$
  \fitem \textbf{Display formula:}
    \[ \text{Important} = \frac{\text{formula here}}{x} \]
  \fitem \textbf{With sub-items:}
    \begin{sflist}
      \item Sub-item 1
      \item Sub-item 2
    \end{sflist}
\end{flist}
\hackbox{Hack content here. Can include math: $\alpha^2 + \beta^2 = (\alpha+\beta)^2 - 2\alpha\beta$}
\trapbox{Trap content here. Be specific about the JAMB trap.}
 
% ... more sections ...
 
\end{multicols}
 
\vspace{10pt}
% CLOSING BOX
\begin{tcolorbox}[enhanced, colback=hackbg, colframe=hackborder,
  boxrule=1.5pt, arc=6pt, left=14pt, right=14pt, top=10pt, bottom=10pt]
{\color{hackborder}\large\bfseries YOUR CLOSING TITLE}
\vspace{6pt}
\begin{enumerate}[leftmargin=20pt, itemsep=6pt, topsep=2pt]
  \item \textbf{Point one:} Explanation here.
  \item \textbf{Point two:} Explanation here.
\end{enumerate}
\vspace{4pt}
\hfill{\normalsize\color{accentgreen}\textbf{Closing motivational line.}}
\end{tcolorbox}
 
\end{document}
```
 
---
 
## Key Rules
 
- **Always use `xelatex`**, never `pdflatex` — Poppins requires fontspec.
- **Math**: Use `\[ ... \]` for standalone formulas. Use `$...$` only for inline math. Use `\dfrac` for fractions inside bullet items.
- **NEVER use Unicode special characters** like `★`, `▶`, or `◆` directly — they fail silently in math mode. Use `$\blacktriangleright$`, `$\bullet$` etc. If a symbol causes "Missing character" warnings, remove it entirely — do not substitute a workaround.
- **Run twice**: `xelatex` twice ensures layout stability.
- **Ignore non-fatal warnings** like `\backepsilon already defined` — from `unicode-math`, harmless.
- **Page count**: Do not try to reduce pages. 6–10 pages for a full reference sheet is expected and desirable.
- **Hack/Trap boxes**: Always place `\hackbox{}` and `\trapbox{}` *after* the `flist`, not inside it.
- **Major section banners**: Use full-width dark blue tcolorbox banners to visually separate major subject areas. Place inside `multicols` — they span one column naturally.
---
 
## Example Compile Commands
 
```bash
cd /home/claude
xelatex -interaction=nonstopmode mysheet.tex
xelatex -interaction=nonstopmode mysheet.tex
cp mysheet.pdf /mnt/user-data/outputs/My_Sheet.pdf
```
