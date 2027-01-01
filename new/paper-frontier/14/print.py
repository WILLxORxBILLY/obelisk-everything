"""Generate the portable reading edition from the pinned research notes."""
import re, subprocess as sp, sys, tempfile
from urllib.parse import urljoin
from pathlib import Path
out=Path(sys.argv[1]).resolve()
here=Path(__file__).resolve().parent
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a2a84bec59de675081462bdf6d764e807daabfd/new/paper-frontier/14/'
header=r'''\documentclass[10pt,a4paper]{article}
\usepackage[margin=23mm,top=24mm,bottom=24mm]{geometry}
\usepackage{amsmath,amsfonts,amssymb,fontspec,graphicx,xcolor,longtable,array,booktabs,calc,fancyhdr,titlesec,hyperref,needspace}
\definecolor{ink}{HTML}{162D3C}
\definecolor{teal}{HTML}{006E69}
\definecolor{red}{HTML}{B04329}
\setmainfont{Liberation Serif}
\setsansfont{Liberation Sans}
\setmonofont{DejaVu Sans Mono}[Scale=0.83]
\hypersetup{colorlinks=true,urlcolor=teal,linkcolor=teal,pdftitle={Obelisk 14 | The missing reference}}
\pagestyle{fancy}\fancyhf{}\fancyhead[L]{\footnotesize\sffamily\bfseries OBELISK\quad/\quad FRONTIER 14}
\fancyhead[R]{\footnotesize\sffamily\color{teal}1 JANUARY 2027}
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
{\sffamily\color{red}\bfseries RESEARCH NOTES\qquad A--C}\par\vspace{6mm}
{\fontsize{30}{34}\selectfont\bfseries The missing reference}\par
\vspace{2mm}
{\large Can the reversed PairFold encounter certify itself?}\par\vspace{4mm}
\includegraphics[width=\linewidth]{Orders.pdf}
\subsection{Reading guide}

\textbf{A\quad Which operand breaks the symmetry?} The U8 bank produces its own test for the missing direction. Two residents remain exchangeable until a transverse input arrives. Four historical probes suffice in the worst case at a delay of 24 ticks.\par
\textbf{B\quad Why fourteen of fifteen?} Every transition belongs to two order squares. Binary signs cannot oppose the two routes in all fifteen. A shortest repair uses five fourth-root transitions. A different repair uses an extra index bit.\par
\textbf{C\quad What remains unobservable?} Four worlds agree on every ordinary reply. Even when a complete internal frame is available, physical identity and relative arm consistency need independent evidence.\par
\smallskip
{\small\color{teal}The results are written derivations. Formal and computational checks have the limited scope recorded in the linked evidence. No claim of priority or physical implementation.}
'''
def run(*args):
    return sp.run(args,check=True,capture_output=True)
with tempfile.TemporaryDirectory() as folder:
    p=Path(folder)
    for name in ['Orders','Schedules']:
        (p/(name+'.pdf')).write_bytes((here/(name+'.pdf')).read_bytes())
    run('inkscape',str(here/'Petersen.svg'),'--export-filename='+str(p/'dual.pdf'))
    (p/'Assembly.png').write_bytes((here/'Assembly.png').read_bytes())
    (p/'Bank.png').write_bytes((here/'Bank.png').read_bytes())
    src=header
    for name in ['Reference','Orders','Boundary']:
        md=(here/(name+'.md')).read_text()
        md=re.sub(r'\]\((?!https:)([^)]+)\)',lambda m:']('+urljoin(base,m[1])+')',md)
        md=md.replace('⅔',r'$2/3$').replace('∎',r'$\square$').replace('–','--').replace('↔',r'$\leftrightarrow$')
        body=sp.check_output(['pandoc','-f','markdown+tex_math_dollars','-t','latex','--wrap=none'],input=md.encode()).decode()
        if name=='Reference':
            body=body.replace(r'\subsection{Theorem 1',r'\par\bigskip\includegraphics[width=\linewidth]{Bank.png}\par{\small\color{teal}The U8 decision on the actual held square. Seven independent directions are attainable without a second target.}\clearpage\subsection{Theorem 1')
            body=body.replace(r'\subsection{Theorem 2',r'\clearpage\includegraphics[width=\linewidth]{Schedules.pdf}\par\subsection{Theorem 2')
        if name=='Orders':
            body=body.replace(r'\subsection{Theorem 4',r'\clearpage\subsection{Theorem 4')
            body=body.replace(r'\subsection{Theorem 3',r'\par\bigskip\includegraphics[width=\linewidth]{Assembly.png}\par{\small\color{teal}The reversed rank-eight assembly with the five fourth-root transitions in magenta. The interface is a sign compiler. Its fifteen negative results are formal.}\clearpage\subsection{Theorem 3')
            body=body.replace(r'\textbf{Why the minimum',r'\par\centerline{\includegraphics[width=.41\linewidth]{dual.pdf}}\par\textbf{Why the minimum')
        src+=r'\clearpage'+'\n'+body
    (p/'notes.tex').write_text(src+r'\end{document}')
    for i in range(2):
        proc=sp.run(['xelatex','-halt-on-error','-interaction=nonstopmode','notes.tex'],cwd=p,capture_output=True)
        if proc.returncode:
            print(proc.stdout.decode()[-900:]);sys.exit(1)
    print('\n'.join(l for l in (p/'notes.log').read_text().splitlines() if 'Overfull' in l or 'Missing character' in l or 'Output written' in l))
    out.write_bytes((p/'notes.pdf').read_bytes())
