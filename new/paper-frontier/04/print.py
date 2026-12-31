"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/3d968730293d9d18c654316081649b8814ef131a/new/paper-frontier/04/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 04 | The amplitude transition}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 04}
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
\widowpenalty=10000\clubpenalty=10000
\raggedbottom
\begin{document}
\color{ink}
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad X4--X6}\par\vspace{6mm}
{\fontsize{33}{36}\selectfont\bfseries The amplitude transition}\par
\vspace{2mm}
{\large Projected Gaussian permanents on the endpoint kernel.}\par\vspace{4mm}
\includegraphics[width=\linewidth]{mass.pdf}
\subsection{Reading guide}
\textbf{I\quad Exact spectrum.} Two peaks compete at $1.60430109\sqrt{N}$. The critical window has relative width $1/N$. The best cosine from endpoint totals alone tends to $0.7050$ at its center.\par
\textbf{II\quad Circuits.} Assuming Xu's Gaussian theorem, the same transition holds for sums subject to a spectral restriction. The unrestricted circuit threshold remains open.\par
\textbf{III\quad Geometry.} A fixed total mass bounds the response on every positive table. On the original four bins the two preparations agree in permanent but their midpoint separates.\par
\smallskip
{\small\color{teal}The results are written derivations. Formal and computational checks have the limited scope recorded in the linked evidence. No claim of priority or physical implementation.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['mass','fibre']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name,fig in [('Spectrum',None),('Transfer',None),('Geometry','fibre')]:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Spectrum':
            body=body.replace(r'\subsection{Which hardness threshold?',r'\clearpage\subsection{Which hardness threshold?')
            body+=r'''
\subsection{Finite approach to the window center}
At $c=c_*$ the predicted limiting low and high squared masses are $1.306350$ and $0.705639$ respectively. The two pieces approach their limits at different rates. Here the cut is $j<0.30N$. Values were computed from the positive recurrence with 50 decimal digits of working precision.
\begin{center}
\begin{tabular}{rrrr}
\toprule
$N$ & Low mass & High mass & Endpoint cosine \\
\midrule
256 & 1.601665 & 0.555647 & 0.680838 \\
1,024 & 1.356722 & 0.681630 & 0.700423 \\
4,096 & 1.309533 & 0.708473 & 0.703945 \\
16,384 & 1.307089 & 0.706375 & 0.704739 \\
\midrule
Limit & 1.306350 & 0.705639 & 0.704997 \\
\bottomrule
\end{tabular}
\end{center}
A fixed positive offset in $t$ leaves a positive limiting cosine. Making the cosine vanish requires $t$ to grow. No fixed offset, however large, gives stretched exponential suppression as $N$ grows.
'''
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
