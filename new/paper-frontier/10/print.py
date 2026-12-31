"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/43022e8d47995f25e0915828970eec3df5c4801a/new/paper-frontier/10/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 10 | Checking a return}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 10}
\fancyhead[R]{\footnotesize\sffamily\color{teal}31 DECEMBER 2026}
\fancyfoot[R]{\sffamily\small\thepage}\fancyfoot[L]{\sffamily\footnotesize\color{teal}\href{'''+base+r'''README.md}{Evidence and reproducible artifacts}}
\titleformat{\section}{\raggedright\fontsize{18}{21}\selectfont\bfseries\sffamily\color{ink}}{}{0pt}{}
\titleformat{\subsection}{\large\bfseries\sffamily\color{teal}}{}{0pt}{}
\titleformat{\subsubsection}{\bfseries\sffamily\color{red}}{}{0pt}{}
\setlength{\parindent}{0pt}\setlength{\parskip}{4pt plus 1pt minus 1pt}
\setlength{\emergencystretch}{2em}
\setlength{\headheight}{14pt}
\linespread{1.035}\sloppy
\setcounter{secnumdepth}{0}
\providecommand{\tightlist}{\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}
\newcommand{\tightmath}{\small}\widowpenalty=10000\clubpenalty=10000
\raggedbottom
\begin{document}
\color{ink}
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad A--D}\par\vspace{6mm}
{\fontsize{33}{36}\selectfont\bfseries Checking a return}\par
\vspace{2mm}
{\large A verified comparison, a missing parity and the cost of waiting.}\par\vspace{4mm}
\includegraphics[width=\linewidth]{wires.pdf}
\subsection{Reading guide}

\textbf{A\quad Borrowing one bit.} An interruption hides either the even or the odd ages. One internal XOR is the unique binary supplement up to relabeling. With noisy reads and minimum memory, optimal risk is exactly the harder single-bit risk.\par
\textbf{B\quad A delayed window.} Any late window of the stated width works on the same installation. The remaining parity reveals different coordinates for a real wedge and a binary product.\par
\textbf{C\quad A price for waiting.} A bounded set of modes controls arbitrary age at fixed mass. A diagonal repair relates two walls to one. At a central detector one of the leading modes disappears.\par
\textbf{D\quad Route verification.} On the cover, swapping just two return wires mimics the other bank. Two raw diagonal pilots suffice for the requested product under stable routing. Three certify the entire cube.\par
\smallskip
{\small\color{teal}The results are written derivations. Formal and computational checks have the limited scope recorded in the linked evidence. No claim of priority or physical implementation.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['memory','wires','detectors']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,fig in [('Borrow','memory'),('Windows',None),('Ages','detectors'),('Routing',None)]:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if fig:
            i=body.find('\n\n',body.find(r'\section{'))
            body=body[:i]+r'\par\includegraphics[width=.98\linewidth]{'+fig+'.pdf}'+body[i:]
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
