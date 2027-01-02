"""Generate the portable reading edition from the pinned research notes."""
import json,re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d96dfb942410cb807d462dd05b6965e81c05a24/new/paper-frontier/18/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 18 | Real transport in dimension four}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 18}
\fancyhead[R]{\footnotesize\sffamily\color{teal}2 JANUARY 2027}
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
{\fontsize{30}{34}\selectfont\bfseries Real transport in dimension four}\par
\vspace{2mm}
{\large Local rigidity and an angular obstruction on the six rank-eight charts}\par\vspace{4mm}
\includegraphics[width=\linewidth]{Frames.pdf}
\subsection{What the geometry forces}
\textbf{A\quad Four dimensions locally.} Each of 2,510 edge neighborhoods requires exactly four dimensions for the anticommutation tests. In dimension four, the observed triangle maps would fix the edge up to one sign. The illustrated coloring is a local certificate only.\par
\textbf{B\quad Orientation.} A 460-cube dependence eliminates the remaining orientation character. Another calculation excludes actions that fit discrete coordinate frames with diagonal triangle returns.\par
\textbf{C\quad A gap of more than 55 degrees.} Any four-dimensional solution must have two loops based at a common grade whose commutator exceeds this angle in one of the two projected rotation groups.\par
\textbf{D\quad An exact product theorem.} On 100 grades, four dimensions suffice and are necessary. All 6,142 signatures compatible with the ambient cube test have discrete realizations on that product.\par
{\small\color{teal}The global real minimum is still four or eight. The previously solved signed-permutation minimum is eight. No physical readout is assumed.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['Frames','Rotation','Cubes','Product']:
        run('inkscape',str(here/(name+'.svg')),'--export-filename='+str(p/(name+'.pdf')))
    src=header
    for name in ['Local','Spin','Gap','Product']:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Spin':
            body=body.replace(r'\subsection{Theorem 4',r'\par\bigskip\includegraphics[width=\linewidth]{Cubes.pdf}\clearpage\subsection{Theorem 4')
        if name=='Product':
            body=body.replace(r'\textbf{A constraint on the original actions.}',r'\par\bigskip\includegraphics[width=\linewidth]{Product.pdf}\par\textbf{A constraint on the original actions.}')
        if name=='Gap':
            body=body.replace(r'\subsection{What remains',r'\par\bigskip\includegraphics[width=\linewidth]{Rotation.pdf}\par\subsection{What remains')
        if name=='Product':
            body+=r'''\subsection{Proof status}
The graph and elimination results are computer-assisted proofs. The Lie group and angle arguments are written proofs. Lean checks the finite arithmetic listed in the ledger. The native circuit operates on supplied binary records and uses the published core stand-in. Its 165 generated statements were checked after removing one unused unresolved import.\par
\href{'''+base+r'''README.md}{Open the pinned source and verification ledger.}'''
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
