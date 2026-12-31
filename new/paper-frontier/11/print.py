"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/554fbfe10467695b079ecbe99fafcaaaa7c3b597/new/paper-frontier/11/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 11 | Paid acquisition}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 11}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad A--E}\par\vspace{6mm}
{\fontsize{33}{36}\selectfont\bfseries Paid acquisition}\par
\vspace{2mm}
{\large Authenticated scalar calls and delayed PairFold recovery.}\par\vspace{4mm}
\includegraphics[width=\linewidth]{frontier.pdf}
\subsection{Reading guide}

\textbf{A\quad Verify each delivery.} Private contacts permit two linear checks for a designated cube bit. For a hidden full frame, choosing an even selector saves two receipt comparisons per informative call.\par
\textbf{B\quad Learn a frame.} Adaptive scalar questions attain the counting bound in ranks six and eight even with two adversarially placed data errors.\par
\textbf{C\quad Pay before borrowing.} A common least favorable prior gives an exact product law. A biased tie shows why optimizing two stages independently can fail.\par
\textbf{D\quad Optimize one physical budget.} The cover shows a certified integer crossing for a protected payload, one retained bit and an unknown surviving parity. The converse allows both forms of feedback.\par
\textbf{E\quad Recover both geometries.} Five paired exterior tables suffice to reduce the internal binary supplement from eighteen bits to thirteen. Universal wall cancellation and this controlled writer have different sample prices.\par
\smallskip
{\small\color{teal}The results are written derivations. Formal and computational checks have the limited scope recorded in the linked evidence. No claim of priority or physical implementation.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['ages','paths','frontier']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,fig in [('Contact',None),('Frames','paths'),('Paid',None),('Cuts','ages'),('Storage',None)]:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('⅔',r'$2/3$').replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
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
